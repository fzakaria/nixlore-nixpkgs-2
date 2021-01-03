From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badchars: init at 0.4.0
Date: Sun, 03 Jan 2021 12:46:48 +0000
Message-ID: <108110.rc551001656@nixpkgs.nixlore.dev>
In-Reply-To: <108110.rc550792993@nixpkgs.nixlore.dev>
References: <108110@nixpkgs.nixlore.dev> <108110.rc550792993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108110#discussion_r551001656
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/badchars/default.nix b/pkgs/tools/security/badchars/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "argparse" ""
> +  '';
> +
> +  # no tests are available and no module to install
> +  doCheck = false;

This would lead to an import error as there is no module.
