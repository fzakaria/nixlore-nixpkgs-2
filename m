From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: easily build flatpaks and/or appimages
Date: Fri, 01 Jan 2021 15:07:55 +0000
Message-ID: <108103.c753327410@nixpkgs.nixlore.dev>
In-Reply-To: <108103@nixpkgs.nixlore.dev>
References: <108103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108103#issuecomment-753327410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flatpak has a notion of runtime (mounted to `/usr` inside the sandbox) and an app (mounted to `/app`). Each app has one runtime associated. So you would have to decide if you want to build your runtime or choose some tiny one and stuff everything into the app bundle.

Since you can only use `/usr` or `/app` prefix, you would also need to modify the store paths. For example, in Flatpak tests, we build the test runtime by replacing `/nix/store` with `/usr/store`: https://github.com/NixOS/nixpkgs/blob/5bcc26338d42c8bc53cf9ed4bc2ae7c28ab66f69/pkgs/development/libraries/flatpak/fix-test-paths.patch

https://github.com/flatpak/flatpak-builder might be also interesting.

Also, previous issue for implementing Snap and Flatpak support (much wider scope): https://github.com/NixOS/nixpkgs/issues/30336
