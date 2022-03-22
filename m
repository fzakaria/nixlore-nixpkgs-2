From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Tue, 22 Mar 2022 14:31:10 +0000
Message-ID: <164646.rc832261939@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc832246984@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc832246984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r832261939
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

Ah, yes it does. PGO applies to the compiler, not the linker.
