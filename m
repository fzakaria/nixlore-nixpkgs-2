From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Sun, 29 May 2022 22:13:26 +0000
Message-ID: <174691.c1140534107@nixpkgs.nixlore.dev>
In-Reply-To: <174691@nixpkgs.nixlore.dev>
References: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691#issuecomment-1140534107
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this possible to do with a single parameter?

There is only one top-level parameter visible outside of the file: `unfreeIncludeHDCPBlob`.

The other parameter `platformCanUseHDCPBlob` is not visible outside of `arm-trusted-firmware.nix`.  The `arm-trusted-firmware.nix` file actually builds five platform-specific packages for five different CPUs.  The `platformCanUseHDCPBlob` flag indicates which of these CPUs can delete `hdcp.bin` (without any change in functionality) rather than having to mark the package as `unfree`.

Perhaps I missed some other strategy here?
