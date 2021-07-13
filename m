From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fdroidserver: 1.1.9 -> 2.0.3
Date: Tue, 13 Jul 2021 23:51:50 +0000
Message-ID: <129931.rc669184158@nixpkgs.nixlore.dev>
In-Reply-To: <129931.patch.cc79de7c3fbb@nixpkgs.nixlore.dev>
References: <129931@nixpkgs.nixlore.dev> <129931.patch.cc79de7c3fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129931#discussion_r669184158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -4,17 +4,17 @@
> [...]
> -    sha256 = "098dcg8jdi4q1prfjmd2lbhcyzb8fmmfhbxhid4kqx8vcv7r0iql";
> +    sha256 = "sha256-/tX45t/DsWd0/R9VJJsqNjoOkgGIvqvq05YaVp0pLf0=";
>    };
>  
> -  patchPhase = ''
> +  postPatch = ''
>      substituteInPlace fdroidserver/common.py --replace "FDROID_PATH = os.path.realpath(os.path.join(os.path.dirname(__file__), '..'))" "FDROID_PATH = '$out/bin'"
>      substituteInPlace setup.py --replace "pyasn1-modules == 0.2.1" "pyasn1-modules"

This line lo longer matches this one https://gitlab.com/fdroid/fdroidserver/-/blob/2.0.3/setup.py#L82
