From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.twisted: fix tests
Date: Tue, 17 Jan 2023 12:29:52 +0000
Message-ID: <210910.rc1072149085@nixpkgs.nixlore.dev>
In-Reply-To: <210910.patch.ae4c3a900d46@nixpkgs.nixlore.dev>
References: <210910@nixpkgs.nixlore.dev> <210910.patch.ae4c3a900d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210910#discussion_r1072149085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
> @@ -62,6 +63,16 @@ buildPythonPackage rec {
>        url = "https://github.com/twisted/twisted/pull/11787.diff";
>        hash = "sha256-bQgUmbvDa61Vg8p/o/ivfkOAHyj1lTgHkrRVEGLM9aU=";
>      })
> +  ] ++ lib.optionals (pythonAtLeast "3.11") [

We should send a patch to staging to remove the conditional if possible
