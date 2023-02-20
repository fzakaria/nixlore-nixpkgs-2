From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable extra fonts in kernel configuration
Date: Mon, 20 Feb 2023 10:06:20 +0000
Message-ID: <210070.c1436674756@nixpkgs.nixlore.dev>
In-Reply-To: <210070@nixpkgs.nixlore.dev>
References: <210070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210070#issuecomment-1436674756
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha, thanks.

On side note, I looked for a different consolefont and came up with this. Looks a lot better now :smile: 
```
# For reference, boot.loader.grub.font affects console.font. 20px in GRUB and 16px in console gives a smooth transition (otherwise it looks like the font is resizing)

boot.initrd.systemd.enable = true; # [Experimental] SystemD as PID1 for faster Plymouth and TTY resolution initialization

boot.loader.grub = {
  # ... Rest of GRUB2 config ...

  font = "${pkgs.tamzen}/share/fonts/misc/Tamzen10x20r.otb"; # (pf2/otb/ttf) Invalid font breaks TTY resolution
  fontSize = 20; # Size should match bitmap font size

  gfxpayloadEfi = "3840x1600x32"; # TTY resolution (grub > videoinfo)
  gfxmodeEfi = "auto"; # Grub resolution (overridden by console mode)
  extraConfig = "
    terminal_input console
    terminal_output console
  ";
};

console = {
  earlySetup = true;
  font = "${pkgs.tamzen}/share/consolefonts/Tamzen8x16.psf";
  packages = with pkgs; [ tamzen ];
};
```
