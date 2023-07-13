From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Thu, 13 Jul 2023 15:17:17 +0000
Message-ID: <234318.rc1262715256@nixpkgs.nixlore.dev>
In-Reply-To: <234318.patch.885e601e67f6@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev> <234318.patch.885e601e67f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#discussion_r1262715256
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
> @@ -14,21 +17,26 @@ python3Packages.buildPythonApplication rec {
>      hash = "sha256-dGohG2+HrsuKegPAn1fmpLYPpovEEUsx+C/0sp2/cX0=";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [
> +  buildInputs = [ ] ++ lib.optional ocrSupport tesseract;

```suggestion
  buildInputs = lib.optional ocrSupport tesseract;
```
