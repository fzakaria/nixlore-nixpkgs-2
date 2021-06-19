From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Sat, 19 Jun 2021 04:10:34 +0000
Message-ID: <97365.rc654744655@nixpkgs.nixlore.dev>
In-Reply-To: <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r654744655
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    icoFileToHiColorTheme $out/src/app/Protege.ico $pname $out
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Ontology editor and framework for building intelligent systems";
> +    license = lib.licenses.bsd2;

Protege itself is released under a 2-clause BSD, but this is the distribution version, which includes third-party plugins. These come with a variety of licenses that can be extracted from the individual JARs.

From what I could see, there are pieces that come under Apache 2.0, Eclipse Public License 1.0 and LGPL 3.0 (don't know if in the "only" or "or later" form, though). It may be good to include these additional licenses here.
