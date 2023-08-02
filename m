From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Wed, 02 Aug 2023 12:43:22 +0000
Message-ID: <244727.rc1281850920@nixpkgs.nixlore.dev>
In-Reply-To: <244727.rc1281838633@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev> <244727.rc1281838633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#discussion_r1281850920
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -46,13 +54,35 @@ edk2 = buildStdenv.mkDerivation {
> [...]
> +    # Update the OpenSSL used APIs to 1.1.1t in EDK2…
> +    # OpenSSL3 PoC exist: https://patchew.org/EDK2/cover.1679026329.git.yi1.li@intel.com/
> +    # Unvendor only when OpenSSL3 support lands otherwise fix everything that breaks, I guess?
> +    patches = [
> +      # This patch has been reflowed for nixpkgs usage.
> +      # It drops submodule modification.
> +      # As the patch is too big for in-tree inclusion, we decided to web archive it
> +      # and fetch it.

> It also doesn't look so good that the same person is (a) the nixpkgs UEFI expert (b) the author of this PR (c) the author of the patch (d) not hosting said patch themselves.

I would love if you would not do insinuations and be clear about what you would like out of it.

We have been going through some hoops to coordinate in some channels you were not, this PR may lack of context, but I also lack a lot of time, anyone is free to adopt this PR to expedite in a better fashion. I **really** do not appreciate going on me like this, especially with insinuations.

> Honestly if the patch is nixpkgs-specific then even if it's big it needs to go in-tree, for lots of reasons.

I would prefer this too and this was my first choice, after discussion, it was suggested to move it into webarchive like we do it for many other things in-tree, use grep to discover this.

> If it absolutely can't go in-tree then it should go on tarballs.nixos.org.
> fetchpatch FODs hash the normalized patch, not the thing that was fetched by curl... it's very much not an archival mechanism. If archive.org decides to start mangling this patch, or adds banner ads to it or something silly like that, or just deletes it, we're going to have a nightmare of a time reproducing what went on here.

Sure, but please take this matter in policy land, we are already using this and this is already a risk, plus, we are supposedly collecting via the find-tarballs script all the FODs and archiving them in tarballs.nixos.org, therefore, even this patch will end up there…
