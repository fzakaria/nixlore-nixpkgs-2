From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: Add a persistent option
Date: Thu, 20 May 2021 01:40:33 +0000
Message-ID: <123434.rc635688790@nixpkgs.nixlore.dev>
In-Reply-To: <123434.rc634274802@nixpkgs.nixlore.dev>
References: <123434@nixpkgs.nixlore.dev> <123434.rc634274802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123434#discussion_r635688790
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -669,6 +689,10 @@ in {
>          # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo
>          // mapAttrs' mkRepoService repos;
>  
> +      systemd.timers =
> +        # A job named "foo" is mapped to systemd.timers.borgbackup-job-foo
> +        mapAttrs' mkBackupTimers jobs;

Thanks, applied this change.
