From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 20:46:19 +0000
Message-ID: <245005.c1861598306@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1861598306
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Slightly OT but have you managed to get any OpenVR games running using opencomposite? Whenever I start BeatSaber with `PRESSURE_VESSEL_FILESYSTEMS_RW=$XDG_RUNTIME_DIR/monado_comp_ipc WINEDLLOVERRIDES="winhttp=native,builtin" XR_RUNTIME_JSON=/run/current-system/sw/share/openxr/1/openxr_monado.json VR_OVERRIDE="/nix/store/28xa4538qymwjm7qkf0g0s4p2s9cd0vy-opencomposite-unstable-2023-09-11/lib/opencomposite" %command% --verbose` `C:\windows\system32\steam.exe` tries to deref `0x0000000000000000` and the game doesn't launch.

It used to work for me just a few months ago and I am not sure what broke it. Maybe you can try https://github.com/NixOS/nixpkgs/pull/274529

I had success running [H3VR](https://steamdb.info/app/450540/) using OpenComposite before.

Edit: Also feel free to try `opencomposite-helper` that I packaged alongside OpenComposite. It sets `PRESSURE_VESSEL_FILESYSTEMS_RW`, `VR_OVERRIDE` and `XR_RUNTIME_JSON` for you
