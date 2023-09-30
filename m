From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 30 Sep 2023 23:32:37 +0000
Message-ID: <236729.rc1342019735@nixpkgs.nixlore.dev>
In-Reply-To: <236729.rc1329395517@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.rc1329395517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1342019735
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -406,18 +350,28 @@ in
> [...]
>                # This is for BindPaths= and BindReadOnlyPaths=
>                # to allow traversal of directories they create in RootDirectory=.
>                UMask = "0066";
> -            };
> +            } //
> +            (
> +            if length sshKeyCred > 1
> +            then { LoadCredentialEncrypted = [ c.sshKey ]; }

You're right, I came up with it on my own. AFAICS it could become a pattern but is not yet.
