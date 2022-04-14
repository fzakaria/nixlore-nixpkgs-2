From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparrow: init at 1.6.4
Date: Thu, 14 Apr 2022 19:09:09 +0000
Message-ID: <167727.c1099539664@nixpkgs.nixlore.dev>
In-Reply-To: <167727@nixpkgs.nixlore.dev>
References: <167727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167727#issuecomment-1099539664
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an issue with the bundled `hwi` which Sparrow uses to communicate with wired hardware wallets. The problem is it's a self-extracting executable of the original Python `hwi`. and it's unable to extract itself. The archive which comes with the executable is appended to the tail of a "bootloader" when the executable is constructed; It's built with PyInstaller. I checked the tail of the file, and found references to paths in the Nix store. This suggests that patchelf is overriding part of the archive, thus corrupting it.

Ideally, we'd use the `hwi` Nix package instead, however that package is currently broken because it depends on an old version of a BitBox2 Python package.

I think the ideal solution is to wait on the next release of `hwi`, since it uses the latest BitBox2 package. Right now, the next release of `hwi` is a release candidate, so perhaps it will be ready in the near future. So let's wait on that before merging this.
