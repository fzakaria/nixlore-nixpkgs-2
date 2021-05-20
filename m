From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shotcut: VAAPI does not work on hybrid graphics
Date: Thu, 20 May 2021 14:58:53 +0000
Message-ID: <123807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123807
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying from https://github.com/mltframework/shotcut/issues/771#issuecomment-845193693, as it's also a nixpkgs issue:

@peti In https://github.com/NixOS/nixpkgs/commit/1accfe77b73c9b2e9b481792b8fd35d0a58d07ba you patched out `vaapi=vaapi0:,connection_type=x11` to be `vaapi=vaapi0`.
In https://github.com/NixOS/nixpkgs/commit/901a37af34032d390a5ca6b3bda5a1ebe632ef62 you removed that patching-out again.

Was it no longer necessary for you with Shotcut `20.07.11`?

It seems the patching-out is necessary for me on NixOS 20.09, with a Thinkpad T25 that has a hybrid NVIDIA GeForce 940MX, and Intel HD graphics.

When trying with `ffmpeg`, it works only **without** the `:,connection_type=x11` (thus resulting in 3x less encoding performance).

---

CC `shotcut` maintainers: @goibhniu @woffs @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123807
