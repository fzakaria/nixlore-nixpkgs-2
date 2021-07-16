From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: relative path console.font no longer applied
Date: Fri, 16 Jul 2021 14:33:47 +0000
Message-ID: <130377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130377
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled the configuration
```
console = {
  font = "ter-i22b";
  packages = [ pkgs.terminus_font ];
};
```

but my console does not have this font. I get an error if I try to run the `systemd-vconsole-setup`:

```
Jul 16 07:16:02 usb-tester14 systemd[1]: Starting Setup Virtual Console...
Jul 16 07:16:02 usb-tester14 systemd-vconsole-setup[30864]: setfont: ERROR setfont.c:421 kfont_load_font: Unable to find file: ter-i22b
Jul 16 07:16:02 usb-tester14 systemd[1]: Finished Setup Virtual Console.
```

This worked in 20.03 but not now in 21.05.

If I specify the absolute path of the font like:

```
console = {
  font = "${pkgs.terminus_font}/share/consolefonts/ter-i22b.psf.gz";
};
```

I do not get that error. (I have not confirmed the font actually gets set since this is a remote computer I don't have immediate access to.)

My current theory is the `consoleEnv` is not available for `systemd-vconsole-setup`.

@rnhmjoj master of console.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130377
