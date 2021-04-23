From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: substitute /bin/grep
Date: Fri, 23 Apr 2021 23:06:11 +0000
Message-ID: <120442.rc619535047@nixpkgs.nixlore.dev>
In-Reply-To: <120442.patch.7748904754a1@nixpkgs.nixlore.dev>
References: <120442@nixpkgs.nixlore.dev> <120442.patch.7748904754a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120442#discussion_r619535047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -161,6 +161,7 @@ in rec {
>      preConfigure =''
>        substituteInPlace src/common/module.c --replace "/sbin/modinfo"  "modinfo"
>        substituteInPlace src/common/module.c --replace "/sbin/modprobe" "modprobe"
> +      substituteInPlace src/common/module.c --replace "/bin/grep" "grep"

```suggestion
      substituteInPlace src/common/module.c \
        --replace "/sbin/modinfo"  "modinfo" \
        --replace "/sbin/modprobe" "modprobe" \
        --replace "/bin/grep" "grep"
```
