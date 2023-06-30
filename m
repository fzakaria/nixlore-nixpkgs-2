From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proxmox-backup-client: 2.4.1 -> 3.0.1, some quality-of-life improvements
Date: Fri, 30 Jun 2023 14:06:14 +0000
Message-ID: <240559.rc1247907858@nixpkgs.nixlore.dev>
In-Reply-To: <240559.rc1246920590@nixpkgs.nixlore.dev>
References: <240559@nixpkgs.nixlore.dev> <240559.rc1246920590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240559#discussion_r1247907858
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/proxmox-backup-client/default.nix b/pkgs/applications/backup/proxmox-backup-client/default.nix
> @@ -37,9 +38,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      hash = "sha256-2YZtjbpYSbRk6rmpjKJeIO+V0YN5PrKsISONXMj4RG0=";
> +    })
> +    (fetchpatch {
> +      name = "0002-docs-drop-all-but-client-man-pages.patch";
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/0002-docs-drop-all-but-client-man-pages.patch?h=proxmox-backup-client&id=83a1f4dfcb04bd181b11954b1d9f5ddfcb72b3d0";
> +      hash = "sha256-oJKQs4SwJvX5Zd0/l/vVr66aPO7Y4AC8byJHg9t1IhY=";
> +    })
> +    ./0001-docs-Add-target-path-fixup-variable.patch

That's not really an option, at least for the first two.

The situation is basically the following:
- A lot of Rust crates it depends on are not published through crates.io (or through other means, for that matter), and are only available via git or Debian packages. The build system assumes that these crates are installed globally and thus available from a local crates registry. The first patch addresses this by simply changing them to use relative paths.
We could *theoretically* package all the crates separately and use them that way, but that would be more effort than it warrants. Maybe I will look into it if I have some spare time to dedicate to this. 
For now, either the patch or we don't package this at all.

- The second patch simply prevents the generation of some (unneeded) man pages, where their source file (a `.rst`) is generated as a separate build-step, depended on all project binaries to be compiled. Thus not strictly necessary, but it would be a waste of resources. 

The third patch, looking at it again, maybe - I'll see what I can do, but this shouldn't be a blocker for this PR.
