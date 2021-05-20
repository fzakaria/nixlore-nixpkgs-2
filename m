From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: add tests
Date: Thu, 20 May 2021 16:49:00 +0000
Message-ID: <123802.rc636279917@nixpkgs.nixlore.dev>
In-Reply-To: <123802@nixpkgs.nixlore.dev>
References: <123802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123802#discussion_r636279917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26862,7 +26862,7 @@ in
>  
>    virt-what = callPackage ../applications/virtualization/virt-what { };
>  
> -  virt-manager = callPackage ../applications/virtualization/virt-manager {
> +  virt-manager = python3Packages.callPackage ../applications/virtualization/virt-manager {

It is better to use regular `pkgs.callPackage` for stuff outside of `python-modules.nix` since this one shadows some arguments with python modules (at least `docutils`, `avahi`). You can use `with python3Packages;` before `checkInputs`.
