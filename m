From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: disable python 3.10
Date: Thu, 12 May 2022 02:19:01 +0000
Message-ID: <172632.rc870892409@nixpkgs.nixlore.dev>
In-Reply-To: <172632.rc870870711@nixpkgs.nixlore.dev>
References: <172632@nixpkgs.nixlore.dev> <172632.rc870870711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172632#discussion_r870892409
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioimaplib/default.nix b/pkgs/development/python-modules/aioimaplib/default.nix
> @@ -15,6 +17,9 @@
>  buildPythonPackage rec {
>    pname = "aioimaplib";
>    version = "0.9.0";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.5" || pythonAtLeast "3.10";

Makes sense. I will add a description to indicate the reason of the link, for future update references.
