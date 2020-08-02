From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/88] Staging next
Date: Sun, 02 Aug 2020 16:15:22 +0000
Message-ID: <94296.c667693756@nixpkgs.nixlore.dev>
In-Reply-To: <94296@nixpkgs.nixlore.dev>
References: <94296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94296#issuecomment-667693756
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libreoffice fails to build https://hydra.nixos.org/build/124674530

I spent a couple of minutes debugging this, and it looks like the breakage comes from the `icu` default being upgraded. Apparently they changed their macros to require semi-colons after them, and at least one is present in the pinned libreoffice version. I guess libreoffice needs to still get `icu64` or be upgraded.
