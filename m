From: "arthus701" <arthus701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Mon, 02 Nov 2020 09:15:26 +0000
Message-ID: <102151.rc515831897@nixpkgs.nixlore.dev>
In-Reply-To: <102151.rc515119180@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.rc515119180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r515831897
X-GitHub-Login: arthus701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/algopy/default.nix b/pkgs/development/python-modules/algopy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchurl {
> +    url = https://files.pythonhosted.org/packages/1e/44/e22102b72f0eb3118d4a9e4815104515e1996c3695c82047eeede8a41f89/algopy-0.5.7.zip;
> +    sha256 = "1pxphhajk6b6kd0ich6jfwrvjv3rw7vz7dswb2iqz1g3zivgcmb9";
> +  };
> +  propagatedBuildInputs = [ numpy scipy ];
> +
> +  doCheck = false;

The tests for algopy fail due to a change in the numpy api. I opened an issue over at the algopy repo, but got no response so far.

For numdifftools the last 5 tests fail, but it appears to have nothing to do with nix. I will open an issue over at their repo as well. I attached the log. ~~but got an error from GitHub. If you want me to, I can still share it as a comment, but I don't see the need to at the moment.~~

[ndtools_log.txt](https://github.com/NixOS/nixpkgs/files/5473845/ndtools_log.txt)
