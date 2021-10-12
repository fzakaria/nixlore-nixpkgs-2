From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Tue, 12 Oct 2021 19:55:33 +0000
Message-ID: <141400.rc727449880@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc727438614@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc727438614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r727449880
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.chapter.md b/doc/builders/trivial-builders.chapter.md
> @@ -47,6 +47,28 @@ These functions write `text` to the Nix store. This is useful for creating scrip
> [...]
> +
> +For example, look at the following code:
> +
> +```nix
> +writeShellApplication {
> +  name = "show-nixos-org";
> +
> +  buildInputs = [ curl w3m ];

Renamed to `runtimeInputs` and made sure `shellcheck` is coming from `pkgsBuildHost`. 

Not sure what to do about the `runtimeInputs` themselves, feels up to the caller to pass the right drvs?
