From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: init at 1.12.6
Date: Wed, 19 Jan 2022 13:27:13 +0000
Message-ID: <155390.rc787742597@nixpkgs.nixlore.dev>
In-Reply-To: <155390.patch.5dd5f15a5fb7@nixpkgs.nixlore.dev>
References: <155390@nixpkgs.nixlore.dev> <155390.patch.5dd5f15a5fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155390#discussion_r787742597
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pdm/default.nix b/pkgs/tools/package-management/pdm/default.nix
> @@ -0,0 +1,187 @@
> [...]
> +    # override resolvelib due to
> +    # 1. pdm requiring a later version of resolvelib
> +    # 2. Ansible being packaged as a library
> +    # 3. Ansible being unable to upgrade to a later version of resolvelib
> +    # see here for more details: https://github.com/NixOS/nixpkgs/pull/155380/files#r786255738
> +    packageOverrides = self: super: {
> +      resolvelib = self.callPackage ../../../development/python-modules/resolvelib {
> +        version = "0.8.1";

you can use `overridePythonAttrs` instead to pass a version and source
