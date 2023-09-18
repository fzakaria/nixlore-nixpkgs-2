From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa broke rendering in Chromium/Chrome/Electron
Date: Mon, 18 Sep 2023 20:03:38 +0000
Message-ID: <244742.c1724288981@nixpkgs.nixlore.dev>
In-Reply-To: <244742@nixpkgs.nixlore.dev>
References: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1724288981
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past week there was a mesa issue opened for a similar bug: https://gitlab.freedesktop.org/mesa/mesa/-/issues/9761 I would have expected something was reported there earlier but I couldn't find anything. 

For a workaround, I have been using the command line flag `--disable-gpu-shader-disk-cache` which for both electron-based applications and chromium-based browsers has resolved the problem without completely disabling all GPU hardware acceleration as recommended elsewhere.

For element-desktop:
```
nixpkgs.config.packageOverrides = pkgs: {
  element-desktop = pkgs.element-desktop.overrideAttrs (old: {
    desktopItem = old.desktopItem.override (old: {
      exec = "element-desktop --disable-gpu-shader-disk-cache %u";
    });
  });
};
```

For brave browser:
```
nixpkgs.overlays = [
  (self: super: {
    brave = super.brave.override {
      commandLineArgs = "--disable-gpu-shader-disk-cache";
    };
  })
];
```
