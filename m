From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sat, 15 Jul 2023 20:12:12 +0000
Message-ID: <243679.rc1264552499@nixpkgs.nixlore.dev>
In-Reply-To: <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264552499
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -1,99 +1,150 @@
> [...]
> +        echo "Testing: $f --help"
> +        "$f" --help
> +      done
> +    '';
> +
> +    passthru = rec {
> +      makePluginPath = lib.makeSearchPathOutput "lib" "lib/purple-${lib.versions.major version}";
> +      pkgs = callPackage ../../../../top-level/pidgin-packages.nix { inherit pidgin; };

let's not add this, instead lets make people use pidginPackages to save some complexity
