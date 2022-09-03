From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add albumentations, qudida, grad-cam, and ttach
Date: Sat, 03 Sep 2022 20:24:19 +0000
Message-ID: <165715.rc962198534@nixpkgs.nixlore.dev>
In-Reply-To: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev> <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715#discussion_r962198534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qudida/default.nix b/pkgs/development/python-modules/qudida/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  ## This post patch creates a requirements.txt which is used by setup.py if it exists
> +  ## otherwise it gets the same dependencies plus opencv-python hardcoded
> +  ## the subsitute stops it from fishing for a source of opencv which we provide with opencv3
> +  postPatch = ''
> +    echo "numpy>=0.18.0" > requirements.txt
> +    echo "scikit-learn>=0.19.1" >> requirements.txt
> +    echo "typing-extensions" >> requirements.txt

Overwriting all of requirements.txt is not desirable.
