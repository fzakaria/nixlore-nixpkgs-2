From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: Add passthru, and change some pre/post hooks
Date: Sat, 04 Jun 2022 14:54:59 +0000
Message-ID: <175749.rc889563444@nixpkgs.nixlore.dev>
In-Reply-To: <175749.patch.af0278308ae5@nixpkgs.nixlore.dev>
References: <175749@nixpkgs.nixlore.dev> <175749.patch.af0278308ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175749#discussion_r889563444
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -59,19 +59,23 @@ stdenv.mkDerivation rec {
>      makeWrapper
>    ];
>    buildInputs = [
> +    luaEnv

I am not sure changing its position here changes anyhting ? I just wanted to say: when you override buildinputs, do it like:
`buildInputs = [ newLuaEnv ] ++ oldBuildInputs` rather than `buildInputs = oldBuildInputs ++ [ newLuaEnv ]`
