From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Fri, 03 Dec 2021 17:23:49 +0000
Message-ID: <142698.rc762117463@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.29990fb83db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762117463
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    propagatedBuildInputs = [
> +      pyrect
> +    ];
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "sha256-F4lDVefSswXNgy1xdwg4QBfBaYqQziT29/vwJC3Qpog=";
> +    };
> +  };

I am not sure that building those dependencies locally is a good idea. If those dependencies are eventually packaged separately here in `nixpkgs`, it is possible to have a very hard to debug issue where incompatible versions of the dependencies are built on `PYTHONPATH`.

Don't know what other folks think. WDYT @SuperSandro2000 ?
