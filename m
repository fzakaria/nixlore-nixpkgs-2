From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Wed, 01 Feb 2023 00:52:30 +0000
Message-ID: <210190.rc1092639444@nixpkgs.nixlore.dev>
In-Reply-To: <210190.rc1091099876@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.rc1091099876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1092639444
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zram-generator.nix b/nixos/tests/zram-generator.nix
> @@ -0,0 +1,17 @@
> [...]
> +    environment.etc."systemd/zram-generator.conf".text = ''
> +      [zram0]
> +      zram-size = ram / 2
> +    '';
> +    systemd.packages = [ pkgs.zram-generator ];
> +  };
> +
> +  testScript = ''

@flokli I would say it should just go in the `systemd` module next to the `fsck` part, since it's really a systemd feature that's being fixed.

Actually, I forgot I kinda did part of this in a toy commit a while back. Supporting `makefs`/`mkswap` is a touch more involved since those units are created by generators. Here's a commit I toyed around with a while ago that switched `autoFormat` and `autoResize` to use `makefs` and `growfs`: https://github.com/NixOS/nixpkgs/commit/bb0cd5d48ae7f4feb85848d7c42aa42185306ae3

The relevant bit is the `systemd` module, where I added a section of fixups for `makefs` (I didn't do `mkswap`). I had to add `overrideStrategy = "asDropin"` because of the generator thing, and I *should* have set `path` the same way its set for `fsck` for consistency but it's a little different
