From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kotsu: init at 0.3.3
Date: Mon, 18 Sep 2023 13:11:00 +0000
Message-ID: <255695.rc1328701779@nixpkgs.nixlore.dev>
In-Reply-To: <255695.rc1328557626@nixpkgs.nixlore.dev>
References: <255695@nixpkgs.nixlore.dev> <255695.rc1328557626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255695#discussion_r1328701779
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kotsu/default.nix b/pkgs/development/python-modules/kotsu/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pandas typing-extensions ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-mock
> +    pytest-cov

Got it, in this case we should also remove coverage flags in `setup.cfg`. Removed `pytest-cov` and added patch to remove flags
