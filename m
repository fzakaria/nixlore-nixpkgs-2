From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Mon, 07 Mar 2022 10:11:19 +0000
Message-ID: <162538.rc820556417@nixpkgs.nixlore.dev>
In-Reply-To: <162538.rc820555151@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.rc820555151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r820556417
X-GitHub-Login: mweinelt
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

<s>I would rather not readd support for python2 that way.</s> Wait, that was silly. What is that information based on? I only added an upper bound, due to build failures.
