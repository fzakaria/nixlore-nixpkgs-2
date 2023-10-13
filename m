From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfishtool: init at 1.1.8
Date: Fri, 13 Oct 2023 13:49:05 +0000
Message-ID: <260447.rc1358294534@nixpkgs.nixlore.dev>
In-Reply-To: <260447.patch.6eccad0f4eaf@nixpkgs.nixlore.dev>
References: <260447@nixpkgs.nixlore.dev> <260447.patch.6eccad0f4eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260447#discussion_r1358294534
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redfishtool/package.nix b/pkgs/by-name/re/redfishtool/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-X/G6osOHCBidKZG/Y2nmHadifDacJhjBIc7WYrUCPn8=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [ requests python-dateutil ];
> +
> +  doCheck = false;

There should probably be a comment explaining the reason why checks are disabled; the package seems to build fine with them enabled, too. Emits a few warnings, though.
