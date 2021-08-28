From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: update, add tests; hxcpp: build static executables
Date: Sat, 28 Aug 2021 10:25:46 +0000
Message-ID: <135894.rc697849992@nixpkgs.nixlore.dev>
In-Reply-To: <135894.rc697781407@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev> <135894.rc697781407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894#discussion_r697849992
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haxe/default.nix b/pkgs/test/haxe/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +        inherit (haxePackages.haxe) version;
> +        inherit src;
> +        nativeBuildInputs = [ haxePackages.haxe haxePackages.hxcs ];
> +        buildPhase = "haxe build-cs.hxml";
> +        installPhase = "install -Dm444 -t ${placeholder "out"} dist/cs/bin/Main.exe";
> +        doInstallCheck = true;
> +        installCheckInputs = [ mono ];
> +        installCheckPhase = "mono ${placeholder "out"}/Main.exe";

Is there any discussion about `${placeholder "out"}` vs environment `$out` ?
I notice slow migration towards the former in nixpkgs. Not only in new code, but also changes from environment to placeholder in existing code
