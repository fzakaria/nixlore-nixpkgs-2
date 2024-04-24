From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] plaso: init at 20230311
Date: Wed, 24 Apr 2024 09:21:16 +0000
Message-ID: <232046.rc1577575481@nixpkgs.nixlore.dev>
In-Reply-To: <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
References: <232046@nixpkgs.nixlore.dev> <232046.patch.9380a7f84dcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232046#discussion_r1577575481
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acstore/default.nix b/pkgs/development/python-modules/acstore/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  version = "20230226";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-MDeWOU1cv6dW8LL2UmdUbSwm0vg4YfxvpTDTb15+/+s=";
> +  };
> +

The upstream repo contains [tests](https://github.com/log2timeline/acstore/tree/main/tests). We should run them if possible,

```suggestion

  pythonImportsCheck = [
    "acstore"
  ];
```
