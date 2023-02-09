From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Thu, 09 Feb 2023 14:33:38 +0000
Message-ID: <215116.rc1101546814@nixpkgs.nixlore.dev>
In-Reply-To: <215116@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#discussion_r1101546814
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fvcore/default.nix b/pkgs/development/python-modules/fvcore/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pname = "fvcore";
> +  disabled = pythonOlder "3.6";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "fvcore";
> +    rev = version;

It seems like there isn't a tag or release with the specified version number. When attempting to build the package, the process fails with a 404 error. Here is the error message:
```
trying https://github.com/facebookresearch/fvcore/archive/0.1.5.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0    14    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
```
