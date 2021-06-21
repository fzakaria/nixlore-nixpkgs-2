From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmail: fix calling ext. applications
Date: Mon, 21 Jun 2021 12:10:38 +0000
Message-ID: <108824.c864982525@nixpkgs.nixlore.dev>
In-Reply-To: <108824@nixpkgs.nixlore.dev>
References: <108824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108824#issuecomment-864982525
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, those patches are quite NixOS-specific (hardcoding the binary path for external applications called via `QStandardPaths::findExecutable()` to their store path), as on all other distros, said external applications should be located dynamically based on the runtime environment's `$PATH`.

Auto-patching all usages of `QStandardPaths::findExecutable()` during buildtime (even for all other Qt applications) won't work as well, as there's no proper way to always determine the application to be executed.

So wrapping `kmail` + `kontact` seperately seems to be most reasonable approach IMHO.
