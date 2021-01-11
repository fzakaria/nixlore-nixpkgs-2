From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.unite-shell: init at 44
Date: Mon, 11 Jan 2021 04:38:05 +0000
Message-ID: <108714.c757619564@nixpkgs.nixlore.dev>
In-Reply-To: <108714@nixpkgs.nixlore.dev>
References: <108714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108714#issuecomment-757619564
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: Package ‘gnome-shell-extension-unite-shell-44’ in /home/hotpi/src/nixpkgs2/pkgs/desktops/gnome-3/extensions/unite-shell/default.nix:33 is marked as broken, refusing to evaluate.

I finally understand why it's broken I was so confused because it worked in my derivation where I ignored the error with `nixpkgs.config.allowBroken = true` because I assumed it's because of the pr. The issue is, that I interpreted `versionAtLeast` wrongly, what I wanted was `versionOlder`.

It should work now:

```bash
> nixpkgs-review pr 108714

1 package built:
gnomeExtensions.unite-shell
```

Thank you for the help.
