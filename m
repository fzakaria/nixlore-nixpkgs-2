From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: update, add tests; hxcpp: build static executables
Date: Sat, 28 Aug 2021 01:04:12 +0000
Message-ID: <135894.rc697781407@nixpkgs.nixlore.dev>
In-Reply-To: <135894.patch.3b86ad48f99c@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev> <135894.patch.3b86ad48f99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894#discussion_r697781407
X-GitHub-Login: SuperSandro2000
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

```suggestion
        installPhase = "install -Dm444 -t $out dist/cs/bin/Main.exe";
        doInstallCheck = true;
        installCheckInputs = [ mono ];
        installCheckPhase = "mono $out/Main.exe";
```
