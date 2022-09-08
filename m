From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Thu, 08 Sep 2022 20:39:17 +0000
Message-ID: <186697.rc966400013@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc966095272@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc966095272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r966400013
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "quarto";
> +  version = "1.0.38";
> +
> +  src = fetchurl {
> +    url = "https://github.com/quarto-dev/quarto-cli/releases/download/v${finalAttrs.version}/quarto-${finalAttrs.version}-linux-amd64.tar.gz";

Well, changing the input without changing the hash sounds like a not correctly working hash.
Anyway, if I change the source of the downloader without changing the hash does not work with the current implementation. The builder will interrupt the process as expected. What do you mean here in specific?
