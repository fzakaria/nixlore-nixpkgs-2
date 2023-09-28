From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.darkdetect: init at 0.8.0
Date: Thu, 28 Sep 2023 14:58:23 +0000
Message-ID: <257434.rc1340291670@nixpkgs.nixlore.dev>
In-Reply-To: <257434.rc1340279774@nixpkgs.nixlore.dev>
References: <257434@nixpkgs.nixlore.dev> <257434.rc1340279774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257434#discussion_r1340291670
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/darkdetect/default.nix b/pkgs/development/python-modules/darkdetect/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "darkdetect"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace darkdetect/_linux_detect.py \
> +      --replace "gsettings" "${glib.bin}/bin/gsettings"

They use singular quotes. If this suggestion is because you worry about replacing something in the code that shouldn't be replaced, I'll do the opposite wrapping, then.
