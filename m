From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Tue, 22 Mar 2022 14:20:43 +0000
Message-ID: <164646.rc832246984@nixpkgs.nixlore.dev>
In-Reply-To: <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.patch.51b0b802f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r832246984
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -164,6 +166,20 @@ buildStdenv.mkDerivation ({
> [...]
> +  phases = lib.optionals pgoSupport [
> +    "unpackPhase"
> +    "patchPhase"
> +    "configurePhase"
> +    "buildPhase"
> +    "profilingPhase"
> +    "configurePhase"
> +    "buildPhase"

Does PGO really need another full configure and build phase? Shouldn't it only need to re-link the binary?
