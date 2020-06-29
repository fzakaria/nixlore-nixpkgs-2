From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{confuse,mediafile}: init
Date: Mon, 29 Jun 2020 21:19:08 +0000
Message-ID: <91789.rc447260155@nixpkgs.nixlore.dev>
In-Reply-To: <91789.patch.b2d12f3db253@nixpkgs.nixlore.dev>
References: <91789@nixpkgs.nixlore.dev> <91789.patch.b2d12f3db253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91789#discussion_r447260155
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.3.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "07rbsd9l5widsirbn6rcfadh7gb2bdy2frhlga7bhxdizmhir2pn";
> +  };
> +
> +  propagatedBuildInputs = [ pythonPackages.pyyaml ] ++ lib.optional (pythonOlder "3.4") enum34;

there will never be a <3.4 interpreter other than 2.7, and python2.7 is disabled anyway
```suggestion
  propagatedBuildInputs = [ pyyaml ];
```
