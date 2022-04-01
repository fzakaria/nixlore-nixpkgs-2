From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pylnk: Init at 0.4.2
Date: Fri, 01 Apr 2022 20:48:38 +0000
Message-ID: <166864.rc840909605@nixpkgs.nixlore.dev>
In-Reply-To: <166864.patch.d6ddf68c114b@nixpkgs.nixlore.dev>
References: <166864@nixpkgs.nixlore.dev> <166864.patch.d6ddf68c114b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166864#discussion_r840909605
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylnk3/default.nix b/pkgs/development/python-modules/pylnk3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, twine
> +, invoke
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pylnk3";
> +  version = "0.4.2";
> +

No support for [Python < 3.6](https://github.com/strayge/pylnk/blob/master/setup.py#L32).
```suggestion

  disabled = pythonOlder "3.6";
```
