From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened NixOS profile renders external mouse and keyboard unusable
Date: Sun, 27 Feb 2022 17:07:40 +0000
Message-ID: <161964.c1053617551@nixpkgs.nixlore.dev>
In-Reply-To: <161964@nixpkgs.nixlore.dev>
References: <161964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161964#issuecomment-1053617551
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling the hardening profile whole-sale is expected to break useful functionality & reduce performance.

The first thing I would check is whether all required kernel modules are being loaded.  The profile blocks dynamic loading of kernel modules after boot up.  You may need to explicitly declare additional kernel modules (by adding them to `boot.kernelModules`).
