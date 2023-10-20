From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 14:03:04 +0000
Message-ID: <254813.rc1367020192@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367020192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -1,85 +1,51 @@
> [...]
> -  preInstall = ''
> -    install -D rp $out/bin/rp
> -    wrapProgram $out/bin/rp --prefix PATH : "${ rpBinPath }"
> -    for file in doc/*.1
> -    do
> -      install -D $file $out/share/man/man1/''${file##*/}
> -    done
> +  preBuild = lib.optionalString targetPlatform.isAarch ''

Shouldn't we make this dependend on aarch64? armv8 is only 64 IIRC and this also covers arm5/6/7 currently.
