From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.9.4 -> 13.10.2
Date: Wed, 07 Apr 2021 22:04:50 +0000
Message-ID: <118736.rc609099744@nixpkgs.nixlore.dev>
In-Reply-To: <118736.rc609087622@nixpkgs.nixlore.dev>
References: <118736@nixpkgs.nixlore.dev> <118736.rc609087622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118736#discussion_r609099744
X-GitHub-Login: ghost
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

This specific override might be unnecessary in the next version, if they change back to mimemagic. But for the others it would be a good idea, if they're needed everywhere. But then again, we should already have the necessary overrides to build openssl bindings in the global gemconfig? :o
