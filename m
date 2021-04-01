From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.freebox-api: 0.0.9 -> 0.0.10
Date: Thu, 01 Apr 2021 09:53:36 +0000
Message-ID: <118182.rc605526257@nixpkgs.nixlore.dev>
In-Reply-To: <118182.patch.6a749203b00c@nixpkgs.nixlore.dev>
References: <118182@nixpkgs.nixlore.dev> <118182.patch.6a749203b00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118182#discussion_r605526257
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freebox-api/default.nix b/pkgs/development/python-modules/freebox-api/default.nix
> @@ -2,29 +2,46 @@
> [...]
> +    sha256 = "sha256-yUcHdSHSgWxZl0z7Ue0MestvGhiXkDsxArNoDk0ZkR4=";
>    };
>  
> -  nativeBuildInputs = [ poetry ];
> +  patches = [
> +    (fetchpatch {
> +      name = "switch-to-poetry-core.patch";
> +      url = "https://github.com/hacf-fr/freebox-api/pull/187/commits/07356ac65483bc24fb1ed32612e77f2c2eed0134.patch";

```suggestion
      url = "https://github.com/hacf-fr/freebox-api/commit/07356ac65483bc24fb1ed32612e77f2c2eed0134.patch";
```
