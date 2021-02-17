From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] collection: remove unused inputs, stale substituteInPlace, mark some python packages broken for darwin
Date: Wed, 17 Feb 2021 22:43:10 +0000
Message-ID: <113522.rc577997179@nixpkgs.nixlore.dev>
In-Reply-To: <113522.patch.43743be96016@nixpkgs.nixlore.dev>
References: <113522@nixpkgs.nixlore.dev> <113522.patch.43743be96016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113522#discussion_r577997179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/micronucleus/default.nix b/pkgs/development/tools/misc/micronucleus/default.nix
> @@ -1,38 +1,35 @@
> [...]
> +    cp micronucleus $out/bin
> +    cp 49-micronucleus.rules $out/lib/udev
> +  '';
>  
> +  meta = with lib; {
> +    description = "Upload tool for micronucleus";
> +    homepage = "https://github.com/micronucleus/micronucleus";
> +    license = licenses.gpl3;

The license file in the repo's root [says](https://github.com/micronucleus/micronucleus/blob/master/License.txt) GPLv2 or GPLv3.

The package is only the `commandline` (acc. to line 10). The [header](https://github.com/micronucleus/micronucleus/blob/master/commandline/micronucleus.c) contains the text of the MIT license.

  ```suggestion
    license = licenses.mit;
```
