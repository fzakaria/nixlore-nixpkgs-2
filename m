From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Staging next gnome python
Date: Mon, 31 Jan 2022 12:43:17 +0000
Message-ID: <157516.rc795633471@nixpkgs.nixlore.dev>
In-Reply-To: <157516.patch.a3d0aeee1121@nixpkgs.nixlore.dev>
References: <157516@nixpkgs.nixlore.dev> <157516.patch.a3d0aeee1121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157516#discussion_r795633471
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/statmake/default.nix b/pkgs/development/python-modules/statmake/default.nix
> @@ -24,6 +24,13 @@ buildPythonPackage rec {
>      sha256 = "OXhoQAD4LEh80iRUZE2z8sCtWJDv/bSo0bwHbOOPVE0=";
>    };
>  
> +  postPatch = ''

Why move `postPatch` up? It is lower level action executed with other phases so so far we have been always moving it down (see also https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887).
