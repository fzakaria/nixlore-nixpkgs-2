From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minc-tools: actually build Nifti support
Date: Sun, 05 Jul 2020 23:42:53 +0000
Message-ID: <91071.rc449931906@nixpkgs.nixlore.dev>
In-Reply-To: <91071.patch.28becad9bee2@nixpkgs.nixlore.dev>
References: <91071@nixpkgs.nixlore.dev> <91071.patch.28becad9bee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91071#discussion_r449931906
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/minc-tools/default.nix b/pkgs/applications/science/biology/minc-tools/default.nix
> @@ -14,15 +14,19 @@ stdenv.mkDerivation rec {
>  
>    patches = [ ./fix-netcdf-header.patch ];
>  
> +  postPatch = ''
> +    # add missing CMake module to build NIFTI support
> +    # (the maintainers normally build libminc and minc-tools in a meta-project)

Let's put the comment outside the string body, so it's not set in the builder and doesn't cause rebuilds on updates.  Otherwise LGTM.
