From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Sat, 17 Apr 2021 15:47:23 +0000
Message-ID: <119573.rc615269981@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.f4c9dc066f8b@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.f4c9dc066f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r615269981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sparklines/default.nix b/pkgs/development/python-modules/sparklines/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deeplook";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1hfxp5c4wbyddy7fgmnda819w3dia3i6gqb2323dr2z016p84r7l";
> +  };
> +
> +  buildInputs = [ future ];

future is required at runtime (https://github.com/deeplook/sparklines/blob/v0.4.2/sparklines/__main__.py#L8) and must go to propagatedBuildInputs.
