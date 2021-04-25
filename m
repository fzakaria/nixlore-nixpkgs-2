From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 13:28:47 +0000
Message-ID: <120571.rc619816339@nixpkgs.nixlore.dev>
In-Reply-To: <120571.rc619749919@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev> <120571.rc619749919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#discussion_r619816339
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -78,8 +76,13 @@ let
>        ];
>        script = mkBackupScript cfg;
>        serviceConfig = {
> -        User = cfg.user;
> -        Group = cfg.group;
> +        ExecStartPre = "+${pkgs.writeShellScript "borgbackup-pre-${name}" cfg.preHook}";
> +        ExecStopPost = "+${pkgs.writeShellScript "borgbackup-post-${name}" cfg.postHook}";

>  Is ExecStopPost executed in both the error and success case?

Yes, it is a cleanup job basically.

> post hooks are also used for monitoring. Is there a way to still get exitStatus in this case? 

I suspect we could move the success only case into `ExecStartPost`. This would obviously entail that we change the nomenclature on the hooks a bit. Basically you are looking for `ExecMainStatus`, not sure if that is available in the environment of `ExecStartPost` though. Maybe like so, but not sure how racy that is, given the whole unit still runs at that point.

```
❯ systemctl show borgbackup-job-rootBackup.service --property=ExecMainStatus
ExecMainStatus=0
```
