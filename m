From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.percol: python3 support
Date: Sat, 20 Mar 2021 04:03:53 +0000
Message-ID: <115729.rc598058530@nixpkgs.nixlore.dev>
In-Reply-To: <115729.rc597805732@nixpkgs.nixlore.dev>
References: <115729@nixpkgs.nixlore.dev> <115729.rc597805732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115729#discussion_r598058530
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmigemo/default.nix b/pkgs/development/python-modules/cmigemo/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "0.1.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "09j68kvcskav2cqb7pj12caksmj4wh2lhjp0csq00xpn0wqal4vk";
> +  };
> +
> +  propagatedBuildInputs = [ six cmigemo ];

It does not require an executable from cmigemo. Removed from propagated build inputs:
https://github.com/NixOS/nixpkgs/pull/115729/commits/7d30cd9705e072431eb08c323f4b436dc3d7b2f0#diff-d5dc448c3c8c0ff51881e3516fc05939ac863c6e8a641dfb8c06ab3fb31a3699R12
