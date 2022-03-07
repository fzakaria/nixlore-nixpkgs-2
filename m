From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Mon, 07 Mar 2022 10:09:43 +0000
Message-ID: <162538.rc820555151@nixpkgs.nixlore.dev>
In-Reply-To: <162538@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r820555151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tornado/5.nix b/pkgs/development/python-modules/tornado/5.nix
> @@ -3,12 +3,13 @@
> [...]
> +, pythonAtLeast
>  }:
>  
>  buildPythonPackage rec {
>    pname = "tornado";
>    version = "5.1.1";
> -  disabled = isPy27;
> +  disabled = isPy27 || pythonAtLeast "3.10";

```suggestion
  disabled = pythonOlder "3.5" || pythonAtLeast "3.10";
```
