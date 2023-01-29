From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init at 2.2.15
Date: Sun, 29 Jan 2023 19:52:31 +0000
Message-ID: <213265.rc1090042267@nixpkgs.nixlore.dev>
In-Reply-To: <213265.rc1090003108@nixpkgs.nixlore.dev>
References: <213265@nixpkgs.nixlore.dev> <213265.rc1090003108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213265#discussion_r1090042267
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/audiobookshelf/default.nix b/pkgs/servers/audiobookshelf/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    npmBuildScript = "generate";
> +    npmDepsHash = "sha256-UFmdTWxkOGO73g45NzB51/d1oGOhfNZtOlKSfbTsxPY=";
> +  };
> +
> +  nodeDeps = (import ./node-composition.nix {
> +    inherit pkgs nodejs;
> +    inherit (stdenv.hostPlatform) system;
> +  }).nodeDependencies;

I found another solution in the derivation for jellyfin, let's see if that works
