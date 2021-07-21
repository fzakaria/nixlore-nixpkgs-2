From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 91.0.4472.164 -> 92.0.4515.107
Date: Wed, 21 Jul 2021 09:37:48 +0000
Message-ID: <130877.c884045607@nixpkgs.nixlore.dev>
In-Reply-To: <130877@nixpkgs.nixlore.dev>
References: <130877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130877#issuecomment-884045607
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so luckily this was much easier to fix than expected but we should probably test this on `nixos-unstable` for a few days before backporting it due to the Google Chrome GPU regression (maybe we should add the required flags by default?):
> Note: This won't be the smoothest update. Chromium seems to be fine but
requires gtk3 in $LD_LIBRARY_PATH to find libgtk-3.so.0 (otherwise it
crashes during startup) but Google Chrome fails to initialize
("GPU process exited unexpectedly: exit_code=132") and requires
"--use-gl=angle --use-angle=swiftshader" for hardware(?) acceleration
(which seems to work work fine and performant but SwiftShader should
actually use the CPU instead of the GPU).
