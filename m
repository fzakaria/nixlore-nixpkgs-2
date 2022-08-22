From: "axgfn" <axgfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darkman: init at 1.3.1
Date: Mon, 22 Aug 2022 16:55:24 +0000
Message-ID: <181164.rc951672194@nixpkgs.nixlore.dev>
In-Reply-To: <181164.rc922230917@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev> <181164.rc922230917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164#discussion_r951672194
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --replace "/usr/bin/darkman" "$out/bin/darkman"
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make build
> +    runHook postBuild
> +  '';

It doesn't, though? I added this because the makefile doesn't seem to get used with `buildGoModule`, which is needed for the dependency vendoring.
