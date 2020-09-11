From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Fri, 11 Sep 2020 03:42:43 +0000
Message-ID: <97682.c690855389@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-690855389
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, I posted too quickly; I see now that that code can't immediately be adapted for Electron applications, as it only SUID-ifies the sandbox program for Chromium specifically.  Presumably each of the applications has some other sandbox program that would need to be added to `security.wrappers`.

However, looking at the reported error message, I see it mentions `/nix/store/vxm05gk1ri7rnfhlx9l20506aa3x7fpm-electron-9.0.2/lib/electron/chrome-sandbox`, suggesting that Electron apps can use a single, common sandbox program, which would simplify enabling their sandbox.

Alternatively, they perhaps could use the sandbox program in the Chromium package, so that `security.chromiumSuidSandbox.enable = true` would enable it for Electron apps too, as <https://github.com/NixOS/nixpkgs/blob/4c9b89a764a80d9f280a9197a40454f54d3728a3/nixos/modules/security/chromium-suid-sandbox.nix#L11> seems to suggest as a possibility.
