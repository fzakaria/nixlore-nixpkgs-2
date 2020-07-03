From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cargoBuildFlags
Date: Fri, 03 Jul 2020 02:37:05 +0000
Message-ID: <91689.rc449347873@nixpkgs.nixlore.dev>
In-Reply-To: <91689.patch.226b405b3f1e@nixpkgs.nixlore.dev>
References: <91689@nixpkgs.nixlore.dev> <91689.patch.226b405b3f1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91689#discussion_r449347873
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -199,7 +199,7 @@ stdenv.mkDerivation (args // {
>        -executable ! \( -regex ".*\.\(so.[0-9.]+\|so\|a\|dylib\)" \))
>    '';
>  
> -  checkPhase = args.checkPhase or (let
> +  installCheckPhase = args.checkPhase or (let

If `checkPhase` is changed to `installCheckPhase`, should `doCheck`—

https://github.com/NixOS/nixpkgs/blob/deb78151a9438fb202842d9dbe348365cfd767e0/pkgs/build-support/rust/default.nix#L213

—be changed to `doInstallCheck`?  By my reading of it, [section 6.5.9 of the Nixpkgs manual](https://nixos.org/nixpkgs/manual/#ssec-installCheck-phase) seems to say that `installCheckPhase` won't be run unless `doInstallCheck = true` is set, as [section 6.5.6](https://nixos.org/nixpkgs/manual/#ssec-check-phase) seems to say for `checkPhase` and `doCheck`.
