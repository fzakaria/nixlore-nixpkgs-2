From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sourcehut: fix #198478
Date: Tue, 01 Nov 2022 22:05:58 +0000
Message-ID: <198720.c1299288594@nixpkgs.nixlore.dev>
In-Reply-To: <198720@nixpkgs.nixlore.dev>
References: <198720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198720#issuecomment-1299288594
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because [`werkzeug` only propagates `pyyaml` (through `watchdog`) on non-Darwin systems](https://github.com/NixOS/nixpkgs/blob/741b917812a3fb1ca5db26148b568220d0a5dac4/pkgs/development/python-modules/werkzeug/default.nix#L32-L34), which is where it was getting it from on Linux.
