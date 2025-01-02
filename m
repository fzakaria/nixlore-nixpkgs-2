From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Thu, 02 Jan 2025 15:45:04 +0000
Message-ID: <117578.c2567975407@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-2567975407
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some further experiments, I have an update on the problem @DavHau and I are facing:

After bisecting all possible capabilities, I found that these changes allow NGINX to use PAM again:

```
CapabilityBoundingSet = lib.mkForce [ "CAP_SETUID" /* on top of: */ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
AmbientCapabilities   = lib.mkForce [ "CAP_SETUID" /* on top of: */ "CAP_NET_BIND_SERVICE" "CAP_SYS_RESOURCE" ];
```

Now, I don't think this is a satisfactory solution, as it effectively gives `nginx` sudo rights, so I tried to find out why this should now suddenly be necessary. I traced `setuid` calls using `bpftrace`, and indeed, `nginx` attempts `setuid(0)` for each auth request:

```
[nix-shell:/home/manuel/source/nginx-pam]# cat trace.bt
#!/usr/bin/env bpftrace

tracepoint:syscalls:sys_enter_setuid
{
        $target_uid = args->uid;
        time("%H:%M:%S  ");
        printf("%-6d %-6d %-16s %-6d\n", uid, pid, comm, $target_uid);
        printf("%s\n\n", ustack);
}

[nix-shell:/home/manuel/source/nginx-pam]# ./trace.bt
Attaching 1 probe...
15:43:10  60     3109281 nginx            0

        0x7fe5feee4e08
```

---

After some searching on GitHub, I found this change here:
https://github.com/linux-pam/linux-pam/commit/b3020da7da384d769f27a8713257fbe1001878be

*If* I am reading this right, this change has altered the behavior of `pam_unix.so` such that it now _always_ attempts to verify passwords using a `unix_chkpwd` helper, which _always_ involves `setuid(0)` *UNLESS* the password check has been explicitly built into `pam_unix.so`; see here:
https://github.com/linux-pam/linux-pam/commit/b3020da7da384d769f27a8713257fbe1001878be#diff-d7ff6757d4f74b58323438695015c2f71e3d30c90033a14daae54e4b38faacafR254

...if `HELPER_COMPILE` is defined, then this code would not return `PAM_UNIX_RUN_HELPER`, but wind straight through to the bottom, returning `PAM_SUCCESS`, meaning that the password check would be attempted in the calling process directly, see:
https://github.com/linux-pam/linux-pam/blob/8c2bb459417f363bb6a8ad54081ba671d039a8f6/modules/pam_unix/support.c#L768

So, my understanding so far is that our problems stem mainly from the fact that `pam_unix.so` will attempt to run a password checking binary at all times now, unless we switch to a different build of PAM where `HELPER_COMPILE` has been set. I haven't figured out how the Nixpkgs build of PAM works exactly, though, so I don't know how easy this is to patch in.
