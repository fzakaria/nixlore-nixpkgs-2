From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Sat, 17 Oct 2020 08:33:50 +0000
Message-ID: <98093.rc506887681@nixpkgs.nixlore.dev>
In-Reply-To: <98093.rc506867266@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.rc506867266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r506887681
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redbaron/default.nix b/pkgs/development/python-modules/redbaron/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ baron ];
> +
> +  preCheck = ''
> +    rm -rf tests/__pycache__
> +    rm tests/test_bounding_box.py
> +  ''; #error about fixtures

No, I need to use the --ignore flag, as it is the parsing of the python file that cause problem (removing it also work).
