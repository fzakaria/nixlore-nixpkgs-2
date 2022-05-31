From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atop: Convert log format to fix service start
Date: Tue, 31 May 2022 05:02:06 +0000
Message-ID: <175558.c1141669676@nixpkgs.nixlore.dev>
In-Reply-To: <175558@nixpkgs.nixlore.dev>
References: <175558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175558#issuecomment-1141669676
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix could go into the `atop` package rather than just the module that uses it.

However, the current code is a bit too messy for my taste and nix skills, so amending the module was easiest for me.

I'd even argue that this should be fixed properly upstream.
One approach might be to add an `-i` (in-place) flag to atpoconvert(1) and, only in this mode, allow it accept multiple input files.
The current `atopconvert.c` needs a little reworking for this;  it'd be bigger diff but still an easy enough task for someone interested in this.

For now, I need `atop.service` to run and keep logging, which is critical for system metrics collection.
This patch does that -- incremental improvements can always come afterwards.
