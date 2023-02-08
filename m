From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Wed, 08 Feb 2023 11:18:48 +0000
Message-ID: <213983.c1422434248@nixpkgs.nixlore.dev>
In-Reply-To: <213983@nixpkgs.nixlore.dev>
References: <213983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213983#issuecomment-1422434248
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd do this to troubleshoot:

1. Remove all Steam customisation. Just `{ programs.steam.enable = true; hardware.opengl.driSupport32Bit = true; }`. On regular old 22.11.
2. Move the Steam state directory elsewhere to start with a clean state. You can always revert later by deleting the new state dir and moving the old one back.
3. Use `nixos-rebuild build-vm` and run steam inside it (might require more memory, run it with `-m 2G`).
4. Use `nixos-rebuild build-vm` with nixos-unstable and run steam inside it.
