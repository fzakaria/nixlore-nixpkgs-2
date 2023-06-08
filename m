From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSEnv provides no security boundary for bottles
Date: Thu, 08 Jun 2023 08:53:45 +0000
Message-ID: <236590.c1582167796@nixpkgs.nixlore.dev>
In-Reply-To: <236590@nixpkgs.nixlore.dev>
References: <236590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236590#issuecomment-1582167796
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With

```nix
  programs.firejail = {
    enable = true;
    wrappedBinaries = {
      bottles = {
        executable = "${lib.getBin pkgs.bottles}/bin/bottles";
      };
  };
```

I get

```
Parent pid 798250, child pid 798272
Error: dumpable process
Remove read permission on fseccomp executable
Warning: cleaning all supplementary groups
Error: dumpable process
Remove read permission on fseccomp executable
Error: dumpable process
Remove read permission on fseccomp executable
Warning: cleaning all supplementary groups
Child process initialized in 242.48 ms
bwrap: No permissions to creating new namespace, likely because the kernel does not allow non-privileged user namespaces. On e.g. debian this can be enabled with 'sysctl kernel.unprivileged_userns_clone=1'.
```

So looks like I can't use bwrap in fairjail. :shrug:
