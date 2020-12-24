From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync-v3: init at 3.2.4.40856
Date: Thu, 24 Dec 2020 21:59:31 +0000
Message-ID: <107478.rc548754302@nixpkgs.nixlore.dev>
In-Reply-To: <107478.rc548187247@nixpkgs.nixlore.dev>
References: <107478@nixpkgs.nixlore.dev> <107478.rc548187247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107478#discussion_r548754302
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "3.2.4.40856";
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      fetchurl {
> +        url = "http://s.insynchq.com/builds/${name}_${version}-focal_amd64.deb";
> +        sha256 = "1bvqbbrfn5784nmb2qaflm1rzczqhvghhb6y5zaxrapyhygxbcis";
> +      }
> +    else throw "${name} is not supported on ${stdenv.hostPlatform.system}";

oh yeah good point. Fixing.
