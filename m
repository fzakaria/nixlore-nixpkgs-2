From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Tue, 11 May 2021 17:07:55 +0000
Message-ID: <121222.c838841985@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-838841985
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt the `@privileged` filter already includes these filters:
```
systemd-analyze syscall-filter
...
@privileged
    # All system calls which need super-user capabilities
    @chown
    @clock
    @module
    @raw-io
    @reboot
    @swap
...
```
Duplicates can be removed:
```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index d811879b7b1..033e1584c11 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -850,7 +850,7 @@ in
         PrivateMounts = true;
         # System Call Filtering
         SystemCallArchitectures = "native";
-        SystemCallFilter = "~@chown @cpu-emulation @debug @keyring @ipc @module @mount @obsolete @privileged @raw-io @reboot @setuid @swap";
+        SystemCallFilter = "~@cpu-emulation @debug @keyring @ipc @mount @obsolete @privileged @setuid";
       };
     };
```

Is IPC used here?
https://github.com/nginx/nginx/blob/master/src/os/unix/ngx_shmem.c#L83

and `pipe`
https://github.com/nginx/nginx/blob/master/src/event/ngx_event_pipe.c#L119

```
systemd-analyze syscall-filter
...
@ipc
    # SysV IPC, POSIX Message Queues or other IPC
    ipc
...
    pipe
    pipe2
...
```
