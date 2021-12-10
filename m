From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: SSL peer certificate or SSH remote key was not OK (60)
Date: Fri, 10 Dec 2021 09:40:27 +0000
Message-ID: <147992.c990783086@nixpkgs.nixlore.dev>
In-Reply-To: <147992@nixpkgs.nixlore.dev>
References: <147992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147992#issuecomment-990783086
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need a workaround for now, try sticking this in your `.bashrc` or `.zshrc` or whatever:
```sh
if [ -z "$NIX_SSL_CERT_FILE" -a -f /etc/ssl/cert.pem ]; then
  export NIX_SSL_CERT_FILE=/etc/ssl/cert.pem
fi
```
