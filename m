From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.graphtage: init at 0.2.5
Date: Sat, 27 Feb 2021 10:46:36 +0000
Message-ID: <114546.rc584104254@nixpkgs.nixlore.dev>
In-Reply-To: <114546.patch.082f18c8bde9@nixpkgs.nixlore.dev>
References: <114546@nixpkgs.nixlore.dev> <114546.patch.082f18c8bde9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114546#discussion_r584104254
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphtage/default.nix b/pkgs/development/python-modules/graphtage/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +, tqdm
> +, typing-extensions
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "graphtage";
> +  version = "0.2.5";
> +  disabled = isPy27;

Older Python 3 releases are also [not supported](https://github.com/trailofbits/graphtage/blob/master/setup.py#L37).

```suggestion
  disabled = pythonOlder "3.6";
```
