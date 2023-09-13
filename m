From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootcommander: init at 1.17.00, libopenblt: init at 1.17.00
Date: Wed, 13 Sep 2023 06:20:04 +0000
Message-ID: <243137.rc1324023332@nixpkgs.nixlore.dev>
In-Reply-To: <243137.rc1271607655@nixpkgs.nixlore.dev>
References: <243137@nixpkgs.nixlore.dev> <243137.rc1271607655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243137#discussion_r1324023332
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/bootcommander/default.nix b/pkgs/development/embedded/bootcommander/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchgit, cmake, libopenblt }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "bootcommander";
> +  version = "011500";

To me it looks like versions and tags correspond:

![image](https://github.com/NixOS/nixpkgs/assets/8182846/83c79712-87bc-40cf-ae61-c30b3a746663)
![image](https://github.com/NixOS/nixpkgs/assets/8182846/88d375be-9e6b-44da-932a-8f05ae252c44)

so this should work:

```nix
version = "1.16.00";
src = fetchFromGitHub {
  rev = "openblt_v0${lib.replaceStrings ["."] [""] version}";
};
```

Thechincally this will break as soon as version 10.x.y is released, but I think it's good enough (I don't see any padding function in lib/)
