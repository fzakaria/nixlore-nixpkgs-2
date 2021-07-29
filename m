From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: support cross-compilation by setting AS
Date: Thu, 29 Jul 2021 12:25:48 +0000
Message-ID: <131893.rc679102206@nixpkgs.nixlore.dev>
In-Reply-To: <131893.rc679087051@nixpkgs.nixlore.dev>
References: <131893@nixpkgs.nixlore.dev> <131893.rc679087051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131893#discussion_r679102206
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
>      # CPU detection isn't supported on Darwin and breaks the aarch64-darwin build:
>      "-DCONFIG_RUNTIME_CPU_DETECT=0"
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +    "-DAS_EXECUTABLE=${stdenv.cc.targetPrefix}as"

It doesn't, unfortunately. But we could give a full path here, that should work.

Is that a better approach?
