From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 14:31:28 +0000
Message-ID: <119132.rc611682395@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611532535@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611532535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611682395
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/package.json b/pkgs/servers/mobilizon/package.json
> @@ -0,0 +1,100 @@
> +{
> +  "name": "mobilizon",

did you consider just using a mkDerivation and just using a yarn install inside?
It might not be the recommended way, but if the cost of mkYarnPackage are that high, it could be worth considering.
To be sure I'm thinking about something in the vein of
```
  frontendAssets = stdenvNoCC.mkDerivation {
    pname = "frontend-assets-${pname}";
    nativeBuildInputs = [ nodejs nodePackages.pnpm cacert git ];

    inherit version src;

    configurePhase = ''
      cd assets
      pnpm install
    '';

    buildPhase = ''
      pnpm run deploy
      cd ..
    '';

    installPhase = ''
      cp -r priv/static $out
    '';

    outputHashAlgo = "sha256";
    outputHashMode = "recursive";
    outputHash = "sha256-wxVOFq+K8j4lnL7Jx7MXxWoPDf5coJVh8Zb8LFIgjxY=";

    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
  };
```

replace the pnpm parts with yarn of course.
I dont know if with yarn it actually results in a fixed output derivation.
