From: "queeup" <queeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Sun, 06 Aug 2023 18:45:59 +0000
Message-ID: <244892.c1666942533@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1666942533
X-GitHub-Login: queeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to [this line](https://github.com/NixOS/nixpkgs/blob/fee1e24b3bf15c2ff6ac88658323c2815f697a5b/nixos/modules/system/boot/systemd/journald.nix#L99) your `Storage=none` in your `extraConfig` is not going to work. `Storage=persistent` is hard coded and  `extraConfig` can't change that.

Only solution I found is:
```nix
environment.etc = {
  "systemd/journald.conf".text = pkgs.lib.mkForce ''
    [Journal]
    Storage=volatile
    RuntimeMaxUse=100M
    RuntimeKeepFree=20M
  '';
};
```

I am not sure why [Storage=](https://www.freedesktop.org/software/systemd/man/journald.conf.html#Storage=) is hard coded. Maybe default behavior of systemd is "auto" and ensure /var/log/journal directory exist for make journals persistent.

Here is the first time added: https://github.com/NixOS/nixpkgs/commit/10e865051548f39e8bff205ea09a648c49304d11
