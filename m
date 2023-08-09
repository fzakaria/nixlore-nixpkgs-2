From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 17:19:49 +0000
Message-ID: <248147.c1671842668@nixpkgs.nixlore.dev>
In-Reply-To: <248147@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#issuecomment-1671842668
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the style comments above, seems to work on aarch64-linux. I usually use `wbg` which this doesn't support, so I had to get one of its supported backends onto the `PATH`. The application is kind of missing any graphical feedback about a lack of supported backends so it could be abit awkward to figure out why it's not working OOTB, considering that the `meta.description` doesn't mention it either. I'm definitely against hardcoding any backend in particular though.

Maybe you could add a `meta.longDescription` with the full description line + the warning from the troubleshooting section that a supported backend must be installed?
```nix
  longDescription = ''
    GUI wallpaper setter for Wayland-based window managers that works as a frontend for popular backends like swaybg and swww.

    If wallpaper does not change, make sure that swaybg or swww is installed.
  '';
```

![20230809_18h36m10s_grim](https://github.com/NixOS/nixpkgs/assets/23431373/69be17fb-da7c-4f32-9a1d-ca4133e8da5e)
