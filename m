From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Thu, 22 Feb 2024 19:56:04 +0000
Message-ID: <228586.c1960169526@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1960169526
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just had this issue too. Was scratching my head wondering why all my games just stopped running. So you basically have 2 options:

- Use either `nixos-XX.XX` or `nixos-unstable`, exclusively (for base system <-> compositor-related stuff). I've tried `nixos-unstable` in the past, but it was just too rocky for me.
- Override the `nixpkgs` input on `hyprland` and `wlroots` (as shown by @abmantis). This means that you can't rely on the binary cache, forcing you to suffer through huge build times.

Kinda sucks. I wonder if there is any chance that Hyprland updates can be backported to `nixos-23.11`?
