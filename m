From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: harden ProcSubset and ProtectProc
Date: Mon, 10 May 2021 14:26:10 +0000
Message-ID: <122452.rc629406099@nixpkgs.nixlore.dev>
In-Reply-To: <122452.rc629383762@nixpkgs.nixlore.dev>
References: <122452@nixpkgs.nixlore.dev> <122452.rc629383762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122452#discussion_r629406099
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -1007,13 +1007,15 @@ in
> [...]
>          ProtectClock = true;
>          ProtectControlGroups = true;
>          ProtectHome = true;
>          ProtectHostname = true;
>          ProtectKernelLogs = true;
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
> +        ProtectProc = "noaccess";

As I understand it `noaccess` disables access, whereas `invisible` just hides paths to other processes' metadata but they remain accessible, like a directory with `+x` but no `+r`
```
ProtectProc=
Takes one of "noaccess", "invisible", "ptraceable" or "default" (which it defaults to).
When set, this controls the "hidepid=" mount option of the "procfs" instance for the unit that controls which directories with process metainformation (/proc/PID) are visible and accessible:
when set to "noaccess" the ability to access most of other users' process metadata in /proc/ is taken away for processes of the service.
When set to "invisible" processes owned by other users are hidden from /proc/.
If "ptraceable" all processes that cannot be ptrace()'ed by a process are hidden to it.
If "default" no restrictions on /proc/ access or visibility are made.
For further details see The /proc Filesystem. It is generally recommended to run most system services with this option set to "invisible".
This option is implemented via file system namespacing, and thus cannot be used with services that shall be able to install mount points in the host file system hierarchy.
```
