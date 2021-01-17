From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hug: disable broken marshmallow tests
Date: Sun, 17 Jan 2021 11:54:36 +0000
Message-ID: <109615.rc559170415@nixpkgs.nixlore.dev>
In-Reply-To: <109615.patch.8efbb2791d0d@nixpkgs.nixlore.dev>
References: <109615@nixpkgs.nixlore.dev> <109615.patch.8efbb2791d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109615#discussion_r559170415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hug/default.nix b/pkgs/development/python-modules/hug/default.nix
> @@ -20,19 +20,29 @@ buildPythonPackage rec {
> [...]
> -    mv hug hug.hidden
> -    # some tests attempt network access
> -    PATH=$out/bin:$PATH pytest -k "not (test_request or test_datagram_request)"
> +  checkInputs = [ mock marshmallow pytestCheckHook pytestrunner numpy ];
> +
> +  preCheck = ''
> +    # some tests need the `hug` CLI on the PATH
> +    PATH=$out/bin:$PATH

```suggestion
    export PATH=$out/bin:$PATH
```
