From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.librosa: fix required package pooch
Date: Mon, 17 Aug 2020 16:49:43 +0000
Message-ID: <95605.rc471608406@nixpkgs.nixlore.dev>
In-Reply-To: <95605.rc471607143@nixpkgs.nixlore.dev>
References: <95605@nixpkgs.nixlore.dev> <95605.rc471607143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95605#discussion_r471608406
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pooch/default.nix b/pkgs/development/python-modules/pooch/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      and not decompress \
> +      and not decompress_fails \
> +      and not extractprocessor_fails \
> +      and not processors \
> +      and not processors \
> +      and not processor_multiplefiles \
> +      and not processor_multiplefiles \
> +      and not integration"

also, pytest6 will not support new lines, please use `pytestCheckHook` + `disabledTests` ... which I need up date the docs to show an example

```
  checkInputs = [ pytestCheckHook ];
  disabledTests = [
    "pooch_custom_url"
    ...
  ];
```
