From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nct6687d
Date: Thu, 13 Jul 2023 02:50:49 +0000
Message-ID: <241348.c1633470058@nixpkgs.nixlore.dev>
In-Reply-To: <241348@nixpkgs.nixlore.dev>
References: <241348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241348#issuecomment-1633470058
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
boot.kernelModules = [ "zenpower" "nct6687d" ];
boot.extraModulePackages = let
  kernel = config.boot.kernelPackages.kernel;
  nct6687d = pkgs.stdenv.mkDerivation {
    pname = "nct6687d";
    version = kernel.version;

    src = pkgs.fetchFromGitHub {
      owner = "Fred78290";
      repo = "nct6687d";
      rev = "df1565ad8e9689ca7d9614d656836b32656de0ae";
      hash = "sha256-B59M29d2K0qn6O+KTL4e5+sGmFJonAmjz9C2xbyGbUw=";
    };

    nativeBuildInputs = kernel.moduleBuildDependencies;
    makeFlags = kernel.makeFlags ++ [
      "-C"
      "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
      "M=$(PWD)"
    ];

    buildFlags = [ "modules" ];
    installFlags = [ "INSTALL_MOD_PATH=$(out)" ];
    installTargets = [ "modules_install" ];
  };
in [
  config.boot.kernelPackages.zenpower
  nct6687d
];
```

I leave this here, though I don't need this module anymore myself
