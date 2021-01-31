From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: init at 2.2.3
Date: Sun, 31 Jan 2021 03:45:38 +0000
Message-ID: <111366.rc567359871@nixpkgs.nixlore.dev>
In-Reply-To: <111366.patch.b7d912894c1d@nixpkgs.nixlore.dev>
References: <111366@nixpkgs.nixlore.dev> <111366.patch.b7d912894c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111366#discussion_r567359871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fishnet/default.nix b/pkgs/servers/fishnet/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "niklasf";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "159fwjy70n6lvnhdwv65azgi03r5qcc2m2zpzgz0k3r6cy06faxj";
> +  };
> +
> +  assets = callPackage ./assets.nix { };

Please do not use callPackage in callPackage. I think creating the derivation in a let in would preferable.
