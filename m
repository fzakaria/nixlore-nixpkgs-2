From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Chrome: Wayland support and GPU acceleration is broken since M92
Date: Wed, 21 Jul 2021 11:00:03 +0000
Message-ID: <130921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130921
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GPU acceleration: `--use-gl=angle --use-angle=swiftshader` is required to avoid `GPU process exited unexpectedly: exit_code=132` (which results in a software fallback and bad performance). SwiftShader seems to perform fine (and chrome://gpu even displays "Hardware accelerated") but SwiftShader should actually use the CPU instead of the GPU.

Unfortunately the Wayland support is completely broken (crashes on startup) but it was basically already broken before: #103049. It's still a regression that makes it worse though.

Google Chrome lacks a dedicated maintainer so these issues will unfortunately persist for now.

Edit: This was with Mesa's `r600` driver btw (Radeon HD 6950 GPU) but it also affects at least the proprietary Nvidia drivers: #131440.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130921
