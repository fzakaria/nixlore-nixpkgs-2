From: "guyonvarch" <guyonvarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] ammonite_2_xx: 2.3.8 -> git, ammonite_3_00: init at 3.0.0-M3
Date: Thu, 01 Dec 2022 08:33:05 +0000
Message-ID: <113967.c1333397520@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967#issuecomment-1333397520
X-GitHub-Login: guyonvarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this going? I'd like to be able to use Ammonite with Scala 3, but there appears to be no easy way to do that on NixOS at the moment.

We may just have to update versions in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/ammonite/default.nix#L85-L92:

```nix
{
  ammonite_3_2 = common {
    scalaVersion = "3.2";
    sha256 = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX";
  };
}
```

Locally:

```nix
{
  version = "2.5.5";
  scala_version = "3.2";
  
  ammonite_3_1_3 =
    pkgs.ammonite.overrideDerivation (oldAttrs: {
      src = pkgs.fetchurl {
        url = "https://github.com/lihaoyi/Ammonite/releases/download/${version}/${scala_version}-${version}";
        sha256 = "sha256-j29K0HNgmAzZ7f4uk2xZGtpXNGJcOFSsS2V/XRFQRic=";
      };
    });
}
```

```sh
$ amm
Loading...
Welcome to the Ammonite Repl 2.5.5 (Scala 3.2.0 Java 17.0.3)
```
