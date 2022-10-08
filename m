From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sat, 08 Oct 2022 17:01:15 +0000
Message-ID: <189539.rc990664423@nixpkgs.nixlore.dev>
In-Reply-To: <189539.rc990435692@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev> <189539.rc990435692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#discussion_r990664423
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/build-npm-package/default.nix b/pkgs/build-support/node/build-npm-package/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    inherit src srcs sourceRoot patches;
> +    name = "${name}-npm-deps";
> +    hash = npmDepsHash;
> +  };
> +
> +  inherit (npmHooks.override { inherit nodejs; }) npmConfigHook npmBuildHook npmInstallHook;
> +in
> +stdenv.mkDerivation (args // {

Sure:
```nix
buildGoModule rec {
  pname = "evcc";
  version = "0.104.2";

  src = fetchFromGitHub {
    owner = "evcc-io";
    repo = pname;
    rev = version;
    hash = "sha256-iTU0E8cWDUmTUxWMXW6zsbA0p+F9oyF3RLei73A6BrI=";
  };

  vendorHash = "sha256-tkGKKtPUTGlUpq5V9QzqON9LotAlUeeV2EwmdZ++VNk=";

  npmDeps = fetchNpmDeps {
    inherit src;
    hash = "sha256-qBzj+SfAf41Ew5jUBRrNWVIwTkMpl39UOJ20zjVGaDg=";
  };

  nativeBuildInputs = [ nodejs npmHooks.npmConfigHook ];

  npmInstallFlags = [ "--legacy-peer-deps" ];

  preBuild = ''
    make ui
  '';

  doCheck = !stdenv.isDarwin; # tries to bind to local network, doesn't work in darwin sandbox
}
```

How would the user know to `lib.escapeShellArgs` the value of `npmInstallFlags`, other than us documenting it?
