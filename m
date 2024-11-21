From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 21 Nov 2024 17:51:01 +0000
Message-ID: <188086.c2491897102@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2491897102
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAIU `ExtensionInstallForcelist` only works with the crx's

We have to distinguish forced installs (by extension id, from chrome store), and installing self-built (or unpacked extensions). Forced installs are solved by the mentioned policy.

When looking at installing self-built/unpacked extensions, we have to distinguish again between per-user installation to the `~/.config/chromium/Default/Extensions` and system-wide extensions. Per-user installations are solved by home-manager or similar.

Self-built **and** system-wide extensions are what's missing from chromium on NixOS right now because NixOS doesn't support the `/usr/share/chromium/extensions` directory.

As [@networkException explained on the ungoogled-chromium tracker](https://github.com/ungoogled-software/ungoogled-chromium/issues/2932#issuecomment-2212516130), the most likely course for solving this would be to change the corresponding directory from `/usr/share/chromium/extensions` to something that NixOS supports. I'd suggest `/run/current-system/sw/share/chromium`.
