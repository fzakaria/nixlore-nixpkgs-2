From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable evaluation broken on Hydra (error: [json.exception.type_error.302] type must be string, but is null)
Date: Tue, 26 Oct 2021 04:18:10 +0000
Message-ID: <142918.c951544279@nixpkgs.nixlore.dev>
In-Reply-To: <142918@nixpkgs.nixlore.dev>
References: <142918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142918#issuecomment-951544279
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that patching `hydra-eval-jobs` with NixOS/hydra#1025 would have revealed the real error much more quickly.

```
nixos.tests.gnome-xorg.x86_64-linux: error: undefined variable 'source-sans-pro'

       at /home/anders/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome.nix:456:9:

          455|         source-code-pro # Default monospace font in 3.32
          456|         source-sans-pro
             |         ^
          457|       ];
nixos.tests.gnome.x86_64-linux: error: undefined variable 'source-sans-pro'

       at /home/anders/nixpkgs/nixos/modules/services/x11/desktop-managers/gnome.nix:456:9:

          455|         source-code-pro # Default monospace font in 3.32
          456|         source-sans-pro
             |         ^
          457|       ];
```
