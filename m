From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.imbox: init at 0.1.0
Date: Mon, 25 Apr 2022 07:44:49 +0000
Message-ID: <170213.rc857343244@nixpkgs.nixlore.dev>
In-Reply-To: <170213.patch.03660ca91cd8@nixpkgs.nixlore.dev>
References: <170213@nixpkgs.nixlore.dev> <170213.patch.03660ca91cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170213#discussion_r857343244
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbox/default.nix b/pkgs/development/python-modules/imbox/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  patches = [
> +    ./patches/Support-to-connect-163-mail-server.patch
> +    ./patches/Support-to-parse-chinese-attachment-file-name.patch
> +  ];
> +
> +  propagatedBuildInputs = [ setuptools chardet ];

`setuptools` is usually not a run-time requirement. Unless the module uses `pkg_resources` or alike.
