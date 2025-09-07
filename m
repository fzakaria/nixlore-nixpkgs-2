From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xserver module: Make user-provided config render after default config
Date: Sun, 07 Sep 2025 13:02:12 +0000
Message-ID: <127848.r3194421457@nixpkgs.nixlore.dev>
In-Reply-To: <127848@nixpkgs.nixlore.dev>
References: <127848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127848#pullrequestreview-3194421457
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This pull request is mostly good.

I tested this pull request by doing the following:

1. Create a virtual machine.

1. Tweak the default `configuration.nix` file so that it contains this:

    ```nix
      # Enable the X11 windowing system.
      # You can disable this if you're only using the Wayland session.
      services.xserver.enable = true;

      services.xserver.displayManager.gdm.enable = true;
      services.xserver.desktopManager.gnome.enable = true;
      services.xserver.config = ''
        # This is a test.
      '';
      services.xserver.exportConfiguration = true;
    ```

1. Run `nixos-rebuild boot`.

1. Check the contents of `/etc/X11/xorg.conf`.

When I first tried that procedure, I used the version of Nixpkgs from 292fa7d4f6519c074f0a50394dbbe69859bb6043 (this pull request’s parent commit). The `# This is a test.` comment was placed near the top of `xorg.conf` as expected. I then tried following that procedure again, but this time I used the version of Nixpkgs from this pull request. This time, the `# This is a test.` comment was placed at the bottom of `xorg.conf` as expected. It looks like this pull request works properly.
