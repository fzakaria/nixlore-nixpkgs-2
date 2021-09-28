From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake: 1.16.3 -> 1.16.5
Date: Tue, 28 Sep 2021 21:50:44 +0000
Message-ID: <139808.rc717992516@nixpkgs.nixlore.dev>
In-Reply-To: <139808.patch.40726812071e@nixpkgs.nixlore.dev>
References: <139808@nixpkgs.nixlore.dev> <139808.patch.40726812071e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139808#discussion_r717992516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/automake/automake-1.16.x.nix b/pkgs/development/tools/misc/automake/automake-1.16.x.nix
> @@ -3,13 +3,24 @@
> [...]
>  
> +  patches = [
> +    # Upstream patch to fix default PYTHON_PREFIX location.
> +    # Will be included as a part of upcoming 1.16.5 release.
> +    # Example failing package without the patch is 'rpm'.
> +    # Not a 'fetchpatch' to avoid recursive bootstrap depends.
> +    (fetchurl {
> +      url = "https://git.savannah.gnu.org/cgit/automake.git/patch/m4/python.m4?id=563878435765c439182a4fe4dfb3158c31b2dad9";

I think we want to set name here.
