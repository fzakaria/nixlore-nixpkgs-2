From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 12:44:20 +0000
Message-ID: <142698.rc762557138@nixpkgs.nixlore.dev>
In-Reply-To: <142698.rc762510144@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.rc762510144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762557138
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygetwindow/default.nix b/pkgs/development/python-modules/pygetwindow/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.0.9";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-F4lDVefSswXNgy1xdwg4QBfBaYqQziT29/vwJC3Qpog=";
> +  };
> +
> +  doCheck = false;

This lib is required by pyautogui but doesn't support Linux, it supports windows fully and MacOS partially.

The tests would fail as the imports also fail.

Should I just remove it from PyAutoGUI setup.py?
