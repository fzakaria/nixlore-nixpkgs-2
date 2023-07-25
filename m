From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hugo on darwin can't download modules with openssl error, STORE routines::unregistered scheme
Date: Tue, 25 Jul 2023 14:53:24 +0000
Message-ID: <245185.c1649997146@nixpkgs.nixlore.dev>
In-Reply-To: <245185@nixpkgs.nixlore.dev>
References: <245185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245185#issuecomment-1649997146
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to this, making a wrapper around git that exports `NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt` seems to do the trick; it looks like go (or hugo) resets the environment somehow and removes that variable.
