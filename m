From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.9.4 -> 13.10.2
Date: Wed, 07 Apr 2021 21:40:48 +0000
Message-ID: <118736.rc609087622@nixpkgs.nixlore.dev>
In-Reply-To: <118736.patch.73af9839ce7b@nixpkgs.nixlore.dev>
References: <118736@nixpkgs.nixlore.dev> <118736.patch.73af9839ce7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118736#discussion_r609087622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -32,6 +32,10 @@ let
>          openssl = x.openssl // {
>            buildInputs = [ openssl ];
>          };
> +        ruby-magic-static = x.ruby-magic-static // {
> +          buildInputs = [ file ];
> +          buildFlags = [ "--enable-system-libraries" ];
> +        };

Maybe we can move those override into the global bundle override so that everyone benefits from it.
