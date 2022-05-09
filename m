From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 10:11:25 +0000
Message-ID: <172136.rc867853146@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc867822323@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc867822323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r867853146
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -34,139 +42,101 @@
> [...]
> +
> +    found-version =
> +      if matching-versions == []
> +      then throw ("No registered Mathematica version found to match"
> +                  + " version=${version} and language=${lang}")
> +      else lib.head matching-versions;
> +
> +    drv-name = ./. + "/${lib.versions.major found-version.version}.nix";

This has to be written as `./. + "/..."`. I've tested the other ways and they don't work.
