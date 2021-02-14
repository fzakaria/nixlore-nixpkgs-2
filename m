From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_ocamlPackages:_irmin_2.2.0_=E2=86=92_2.4.0;_g?= =?utf-8?q?it:_2.13_=E2=86=92_3.2.0;_and_related_changes?=
Date: Sun, 14 Feb 2021 14:57:57 +0000
Message-ID: <110184.rc575820429@nixpkgs.nixlore.dev>
In-Reply-To: <110184.patch.e27fbc8536b0@nixpkgs.nixlore.dev>
References: <110184@nixpkgs.nixlore.dev> <110184.patch.e27fbc8536b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110184#discussion_r575820429
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/irmin/http.nix b/pkgs/development/ocaml-modules/irmin/http.nix
> @@ -12,7 +12,7 @@ buildDunePackage rec {
>  
>    propagatedBuildInputs = [ cohttp-lwt irmin webmachine ];
>  
> -  checkInputs = lib.optionals doCheck [ checkseum git-unix irmin-git irmin-mem irmin-test ];
> +  checkInputs = [ digestif checkseum git-unix irmin-git irmin-test ];

```suggestion
  checkInputs = [ digestif checkseum git-unix irmin-git irmin-test git-cohttp-unix ];
```
