From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME Flashback: unbreak & gnome.gnome-bluetooth_1_0: init at 3.34.5
Date: Thu, 31 Mar 2022 14:03:36 +0000
Message-ID: <166569.c1084631967@nixpkgs.nixlore.dev>
In-Reply-To: <166569@nixpkgs.nixlore.dev>
References: <166569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166569#issuecomment-1084631967
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next build failure for `services.xserver.desktopManager.gnome.flashback.enableMetacity`:

```
error: builder for '/nix/store/52ycbm2zmy5yfd6iay473cir1p8nd9a2-gnome-flashback-3.44.0.drv' failed with exit code 1;
       last 10 log lines:
       > ) were not met:
       >
       > No package 'gnome-bluetooth-1.0' found
       >
       > Consider adjusting the PKG_CONFIG_PATH environment variable if you
       > installed software in a non-standard prefix.
       >
       > Alternatively, you may set the environment variables SYSTEM_INDICATORS_CFLAGS
       > and SYSTEM_INDICATORS_LIBS to avoid the need to call pkg-config.
       > See the pkg-config man page for more details.
       For full logs, run 'nix log /nix/store/52ycbm2zmy5yfd6iay473cir1p8nd9a2-gnome-flashback-3.44.0.drv'.
```

Shall we do https://github.com/NixOS/nixpkgs/commit/26e552ee1992c44a228ccb88a0f435e54716310e?
