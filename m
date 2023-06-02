From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenpaste: init at 1.3
Date: Fri, 02 Jun 2023 18:21:49 +0000
Message-ID: <235623.rc1214680194@nixpkgs.nixlore.dev>
In-Reply-To: <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
References: <235623@nixpkgs.nixlore.dev> <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235623#discussion_r1214680194
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/lenpaste/default.nix b/pkgs/servers/lenpaste/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  ldflags = "-w -s -X main.Version=${version}";
> +
> +  fixupPhase = ''
> +    mv $out/bin/lenpaste-unwrapped $out/bin/lenpaste
> +  '';
> +
> +  vendorSha256 = "sha256-PL0dysBn1+1BpZWFW/EUFJtqkabt+XN00YkAz8Yf2LQ=";

Consider moving `vendorSha256` (or the newer `vendorHash`) up a few lines between `src` and `ldflags`.

Both hashes in `src.sha256` (or the newer `src.hash`) and `vendorHash` need to be updated virtually every single version update.
Keeping them a bit closer together (line-wise) is usually preferred :)
