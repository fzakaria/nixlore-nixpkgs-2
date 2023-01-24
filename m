From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 16:15:32 +0000
Message-ID: <212328.rc1085561334@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1085174699@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1085174699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085561334
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/deps.nix b/pkgs/development/libraries/flutter-engine/deps.nix
> @@ -0,0 +1,735 @@
> [...]
> +    url = "https://${owner}.googlesource.com/${repo}.git";
> +    inherit rev sha256 fetchSubmodules;
> +  };
> +
> +  toolchainArch = if hostPlatform.isx86_64 then "amd64" else if hostPlatform.isAarch64 then "aarch64" else throws "Unsupported platform";
> +  ## Note: this must match Flutter Engine's DEPS file
> +in {
> +  "src/buildtools/linux-x64/clang" = fetchcipd {

This is why we use the "bundled" tools in Flutter. I have plans later on with using nixpkgs's ones but not until this version is at least working.
