From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.edlib: init at 1.3.9
Date: Fri, 27 Jan 2023 00:10:32 +0000
Message-ID: <192695.rc1088464272@nixpkgs.nixlore.dev>
In-Reply-To: <192695.rc1088248906@nixpkgs.nixlore.dev>
References: <192695@nixpkgs.nixlore.dev> <192695.rc1088248906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192695#discussion_r1088464272
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edlib/default.nix b/pkgs/development/python-modules/edlib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "1.3.9";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  sourceRoot = "source/bindings/python";
> +
> +  preBuild = ''
> +    cp -r ${edlib.src}/edlib .

Changed to `ln -s` instead of `cp`, thanks.
