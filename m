From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sun, 03 Dec 2023 10:48:27 +0000
Message-ID: <228099.rc1413046145@nixpkgs.nixlore.dev>
In-Reply-To: <228099.rc1412885479@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.rc1412885479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1413046145
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kurbopy/default.nix b/pkgs/development/python-modules/kurbopy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    unzip
> +  ];
> +  preCheck = ''
> +    unzip -o $dist/*.whl

> Anyway, I can just hack it to delete the module from the source directory in `preCheck`, so that it imports the installed copy from the nix store instead. With a comment explaining what's going on. :-)

Thanks for the thorough explanation @danc86 . Could you do me please 1 more favor? In the very well written comment, could you mention that this is a common issue in nixpkgs and it is investigated in https://github.com/NixOS/nixpkgs/issues/255262 ?
