From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Sun, 29 May 2022 22:18:05 +0000
Message-ID: <174691.c1140534953@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#issuecomment-1140534953
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other parameter `platformCanUseHDCPBlob` is not visible outside of `arm-trusted-firmware.nix`.

Okay that is not entirely true.

The new parameter *is not* exposed to users of the `armTrustedFirmware${PLATFORM}` packages.

However it *is* exposed to users who call `buildArmTrustedFirmware` directly.  For example, somebody writing a nixpkgs expression for a new ARM CPU which isn't yet included in `arm-trusted-firmware.nix`.  But for those users it *should* be exposed so they can set it correctly: only they know if the new CPU uses `hdcp.bin` or not.

So I do think we actually need two parameters here.  `platformCanUseHDCPBlob` is an objective fact about the CPU in question whereas `unfreeIncludeHDCPBlob` is a user preference.
