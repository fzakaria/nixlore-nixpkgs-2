From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanovna-saver: init at 0.3.7
Date: Tue, 22 Jun 2021 22:22:31 +0000
Message-ID: <101244.rc656621556@nixpkgs.nixlore.dev>
In-Reply-To: <101244.patch.6bcc200340aa@nixpkgs.nixlore.dev>
References: <101244@nixpkgs.nixlore.dev> <101244.patch.6bcc200340aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101244#discussion_r656621556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6389,6 +6389,16 @@ in {
> [...]
> +    version = "1.4.1";
> +    src = oldAttrs.src.override {
> +      inherit version;
> +      sha256 = "0ndw7zyxd2dj37775mc75zm4fcyiipnqxclc45mkpxy8lvrvpqfy";
> +    };
> +    doCheck = false;
> +    disabled = !isPy3k;
> +  });

Versioned attributes in `python-packages.nix` are not allowed! You have to use `packageOverrides` instead. I will have to remove `nanovna-saver` as well if this is not rectified promptly.
