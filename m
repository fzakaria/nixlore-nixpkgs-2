From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reproducible squashfs images: hard links
Date: Thu, 25 Feb 2021 19:07:56 +0000
Message-ID: <114331.c786133911@nixpkgs.nixlore.dev>
In-Reply-To: <114331@nixpkgs.nixlore.dev>
References: <114331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114331#issuecomment-786133911
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, when fetching the same package from the binary cache, they are separate files:

This is also interesting IMO. Not sure where this difference comes from.

> confirmed with nix-store --dump and nix-store --restore that the NAR format indeed doesn't preserve hard links.

That explains it then and could be considered another problem (the Nix store FS would still have to support hard-links).

> Whether it's better to replace a hard link with a symlink or with a duplicate file depends on the context, I think, so we probably shouldn't have a auto-hook but instead fix this on a per-package basis.

I wonder if that's a complete solution because we have `nix.autoOptimiseStore`:
> If set to true, Nix automatically detects files in the store that have identical contents, and replaces them with hard links to a single copy. This saves disk space. If set to false (the default), you can still run nix-store --optimise to get rid of duplicate files.

So I assume an optimised Nix store would replace copies with hard-links but the symlink approach should still work.
And unfortunately this also means that we cannot avoid hard-links in the Nix store (without "breaking" changes) and that `nix.autoOptimiseStore=true` will likely introduce additional r13y issues.

> I don't see a way to tell mksquashfs to ignore hard links (--no-xattrs doesn't help), so it might be reasonable to avoid having them in /nix/store entirely. I think we should make nix-build --check fail on them.

I wonder if we should contact upstream regarding this as this shouldn't only affect Nixpkgs (@raboof if you don't have time/motivation I could give it a try). From a quick look adding a flag to ignore hard links for r13y could be as easy as adding a conditional here: https://github.com/plougher/squashfs-tools/blob/57930cf4a1dc18a2cad221df40036cd801f85a09/squashfs-tools/mksquashfs.c#L2759 (though it could also break everything).

@raboof anyway, this isn't an objection, feel free to continue with your approach, I'm mainly writing this because it seems like a good idea to "fix" this in `mksquashfs` as well. And huge thanks for all of your amazing and valuable r13y contributions! :)
