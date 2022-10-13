From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perceptualdiff: unbreak on aarch64-darwin
Date: Thu, 13 Oct 2022 08:36:49 +0000
Message-ID: <195686.rc994333492@nixpkgs.nixlore.dev>
In-Reply-To: <195686.rc994032090@nixpkgs.nixlore.dev>
References: <195686@nixpkgs.nixlore.dev> <195686.rc994032090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195686#discussion_r994333492
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -39,6 +39,8 @@ stdenv.mkDerivation {
>    ] ++ lib.optionals stdenv.isDarwin [
>      darwin.cctools
>      fixDarwinDylibNames
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +    autoSignDarwinBinariesHook

Let's keep it consistent with the rest.
