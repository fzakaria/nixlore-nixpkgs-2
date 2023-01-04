From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.orange3: init at 3.34.0
Date: Wed, 04 Jan 2023 20:03:02 +0000
Message-ID: <208939.rc1061840298@nixpkgs.nixlore.dev>
In-Reply-To: <208939.rc1061775236@nixpkgs.nixlore.dev>
References: <208939@nixpkgs.nixlore.dev> <208939.rc1061775236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208939#discussion_r1061840298
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  pythonImportsCheck = [ "AnyQt" ];
> +
> +  meta = with lib; {
> +    description = "A PyQt/PySide compatibility layer";
> +    homepage = "https://anyqt.readthedocs.io";
> +    changelog = "https://github.com/ales-erjavec/anyqt/releases/tag/${version}";
> +    downloadPage = changelog;

Thanks, but that didn't work. ofborg-eval is then running into issues since `maintainers` gets redefined.
I've just removed the `downloadPage` attribute if it was just a copy of `changelog` since it is not strictly necessary.
