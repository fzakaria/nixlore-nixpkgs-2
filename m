From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pur: 5.4.1 -> 5.4.2; fix build
Date: Sun, 07 Nov 2021 01:08:22 +0000
Message-ID: <144955.rc744186899@nixpkgs.nixlore.dev>
In-Reply-To: <144955.patch.45ca602e52bb@nixpkgs.nixlore.dev>
References: <144955@nixpkgs.nixlore.dev> <144955.patch.45ca602e52bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144955#discussion_r744186899
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pur/default.nix b/pkgs/development/python-modules/pur/default.nix
> @@ -1,19 +1,27 @@
> [...]
>  , fetchFromGitHub
> -, pytestCheckHook
>  }:
>  
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      self = py;

```suggestion
```

don't think this line is necessary? at least, I see some other packages that don't do this
