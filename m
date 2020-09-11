From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 06:28:46 +0000
Message-ID: <97702.rc486801011@nixpkgs.nixlore.dev>
In-Reply-To: <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev> <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#discussion_r486801011
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -746,6 +746,86 @@ in
> [...]
> +            '';
> +            arguments = emptyOption ''
> +              For L lines determines the destination path of the symlink.
> +              For c and b, determines the major/minor of the device node, with major and minor formatted as integers,
> +              separated by ":", e.g. "1:3". For f, F, and w, the argument may be used to specify a short string that
> +              is written to the file, suffixed by a newline. For C, specifies the source file or directory.
> +              For t and T, determines extended attributes to be set. For a and A, determines ACL attributes to be set.
> +              For h and H, determines the file attributes to set. Ignored for all other lines.

Maybe all of these descriptions should be a link to upstream's docs? For instance, we can use links such as:

- https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Type
- https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Path
- https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Mode

etc.
