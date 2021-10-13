From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] writeShellApplication: init
Date: Wed, 13 Oct 2021 20:07:41 +0000
Message-ID: <141400.rc728408533@nixpkgs.nixlore.dev>
In-Reply-To: <141400.rc727489920@nixpkgs.nixlore.dev>
References: <141400@nixpkgs.nixlore.dev> <141400.rc727489920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141400#discussion_r728408533
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -249,6 +249,51 @@ rec {
> [...]
> +        ${text}
> +      '';
> +
> +      checkPhase = if checkPhase == null then ''
> +        ${stdenv.shell} -n $out/bin/${name}
> +        ${shellcheck}/bin/shellcheck $out/bin/${name}
> +      ''
> +      else checkPhase;

It should call the hooks, which can be used for this purpose and they should run when the caller wants to add logic via setup hooks.
