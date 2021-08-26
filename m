From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup requires wrong libc version
Date: Thu, 26 Aug 2021 10:53:35 +0000
Message-ID: <135714.c906300381@nixpkgs.nixlore.dev>
In-Reply-To: <135714@nixpkgs.nixlore.dev>
References: <135714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135714#issuecomment-906300381
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you had previously installed a rust toolchain, then `rustup default stable` will reuse that. I suspect this is a problem of an old toolchain installed with a rustup linked against a different libc version.

Try running `rustup uninstall stable && rustup default stable` (or simply `rm -rf ~/.rustup`)
