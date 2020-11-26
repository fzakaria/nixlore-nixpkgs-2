From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FormEncode: 1.3.1 -> 2.0.0
Date: Thu, 26 Nov 2020 02:54:50 +0000
Message-ID: <100194.rc530745182@nixpkgs.nixlore.dev>
In-Reply-To: <100194@nixpkgs.nixlore.dev>
References: <100194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100194#discussion_r530745182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2208,7 +2208,7 @@ in {
>  
>    forbiddenfruit = callPackage ../development/python-modules/forbiddenfruit { };
>  
> -  FormEncode = callPackage ../development/python-modules/FormEncode { };
> +  FormEncode = disabledIf (!isPy3k) (callPackage ../development/python-modules/FormEncode { });

```suggestion
  FormEncode = callPackage ../development/python-modules/FormEncode { };
```
