From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: run ExecStartPost as an unprivileged user
Date: Fri, 14 Aug 2020 21:04:17 +0000
Message-ID: <95294.rc470864316@nixpkgs.nixlore.dev>
In-Reply-To: <95294.patch.8e045b42fd90@nixpkgs.nixlore.dev>
References: <95294@nixpkgs.nixlore.dev> <95294.patch.8e045b42fd90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95294#discussion_r470864316
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -225,16 +225,6 @@ in
>            Contents of the <filename>recovery.conf</filename> file.
>          '';
>        };
> -      superUser = mkOption {

Should be referenced in `mkRemovedOptionModule`. Also, please keep in mind that there are several other upstream modules relying on this option's value.
