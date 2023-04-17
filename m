From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Setuptools rust hook for cross compilation
Date: Mon, 17 Apr 2023 09:07:32 +0000
Message-ID: <212795.rc1168398636@nixpkgs.nixlore.dev>
In-Reply-To: <212795.rc1166502806@nixpkgs.nixlore.dev>
References: <212795@nixpkgs.nixlore.dev> <212795.rc1166502806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212795#discussion_r1168398636
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh
> @@ -0,0 +1,18 @@
> +echo "Sourcing setuptools-rust-hook"
> +
> +setuptoolsRustSetup() {
> +    # This can work only if rustPlatform.cargoSetupHook is also included
> +    if ! command -v cargoSetupPostPatchHook >/dev/null; then

Good point. Applied with a small tweak to the shell.
