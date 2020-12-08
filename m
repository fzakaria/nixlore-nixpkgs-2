From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: fix build with sqlparse 0.4.x
Date: Tue, 08 Dec 2020 18:36:42 +0000
Message-ID: <106334.rc538706111@nixpkgs.nixlore.dev>
In-Reply-To: <106334.patch.d3a43f3c033f@nixpkgs.nixlore.dev>
References: <106334@nixpkgs.nixlore.dev> <106334.patch.d3a43f3c033f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106334#discussion_r538706111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mycli/default.nix b/pkgs/tools/admin/mycli/default.nix
> @@ -28,15 +28,22 @@ buildPythonApplication rec {
>        --ignore=mycli/packages/paramiko_stub/__init__.py
>    '';
>  
> -  meta = {
> +  # TODO: remove with next release
> +  patches = [ ./0001-Remove-unnecessary-use-of-python-2-compat-type-900.patch ];

Can you use fetchpatch and add add above which version is the next version?
