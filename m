From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Mon, 18 Sep 2023 23:50:41 +0000
Message-ID: <236729.rc1329395517@nixpkgs.nixlore.dev>
In-Reply-To: <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.patch.098dba42c16f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1329395517
X-GitHub-Login: lopsided98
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

I can see how this is useful, particularly since using `LoadCredential` for the SSH key somewhat precludes configuring `LoadCredentialEncrypted` manually, but it seems odd that no other service has implemented a similar pattern. I guess the feature is too new?
