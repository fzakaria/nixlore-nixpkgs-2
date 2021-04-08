From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.9.4 -> 13.10.2
Date: Thu, 08 Apr 2021 22:57:54 +0000
Message-ID: <118736.rc610179163@nixpkgs.nixlore.dev>
In-Reply-To: <118736.rc609087622@nixpkgs.nixlore.dev>
References: <118736@nixpkgs.nixlore.dev> <118736.rc609087622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118736#discussion_r610179163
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

> if they're needed everywhere

if a package in the default upstream configuration needs extra build time packages, options or flags then they should be in the global file which you can find at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix.

It makes it easier to use gems in nixpkgs and each package or software does not need to repeat the same overrides.

> we should already have the necessary overrides to build openssl bindings in the global gemconfig?

As far as I can tell they are already in the global config and shouldn't be required here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix#L430
