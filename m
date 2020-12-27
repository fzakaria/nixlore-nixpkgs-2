From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Sun, 27 Dec 2020 20:15:01 +0000
Message-ID: <104848.rc549159300@nixpkgs.nixlore.dev>
In-Reply-To: <104848.rc549087974@nixpkgs.nixlore.dev>
References: <104848@nixpkgs.nixlore.dev> <104848.rc549087974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848#discussion_r549159300
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -9,20 +9,20 @@
> [...]
> -    sha256 = "0j5yxg6ay6sic194skz6vjzg6yvrpb3gvypvs0frjrcjbsl1j4f8";
> +    url = "mirror://kde/stable/kstars/kstars-${version}.tar.xz";
> +    sha256 = "0fpkm75abn0hhdhfyvpfl6n0fr7gvw63xhb4hvwdrglhkf2nxam1";
>    };
>  
>    patches = [
> -    ./indi-fix.patch
> +    ./fs-fixes.patch

I added a comment to the file in the most recent push explaining its purpose. To answer your questions about its nature/origins:

- I wrote the patch specifically for nix based installations
- Future releases will likely need the patch (though it may need to be reorganized if ksutils.cpp changes)
- I spoke with upstream in their matrix channel about the problem, and they are open to upstreaming a more general solution if me or someone else comes along to fix it.

The nature of the problem is that kstars runs other applications (like indi server for telescope control) as subprocesses, with their locations defined in ksutils.cpp. As it stands now, it uses a single $prefix/bin directory to find all of these binaries, whereas Nix uses different nix store paths for each of these dependencies. The patch lets the nix derivation pass individual nix store paths to cmake like "-DINDI_NIX_ROOT=${indilib}" for each of these programs. 

An alternative route I didnt go with would be to have an optional buildEnv wrapper for kstars that throws them all in the same prefix, but i feel that the patch is a more simple solution for the time being. I'm also trying to work out a better solution upstream, at which point the patch can simply be removed.
