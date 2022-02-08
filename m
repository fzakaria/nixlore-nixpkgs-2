From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dovecot utilities not usable from Nix store; must be installed in /etc
Date: Tue, 08 Feb 2022 05:14:04 +0000
Message-ID: <158182.c1032222046@nixpkgs.nixlore.dev>
In-Reply-To: <158182@nixpkgs.nixlore.dev>
References: <158182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158182#issuecomment-1032222046
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the plugin path from an environment valiable seems ok to me.  It's strictly better than hardcoding `/etc/dovecot/modules`:

- It would allow multiple version of dovecot to co-exist peacefully on the same machine
- It would allow running dovecot from the nix store, without installing, which would make it easier to use nix-built dovecot on non-NixOS systems
- The default module path (when the environment variable is not set) could fall back to the upstream behavior, making this a less-invasive change than the current method.
