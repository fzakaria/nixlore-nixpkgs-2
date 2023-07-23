From: "AriFordsham" <AriFordsham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build behind SSL proxy
Date: Sun, 23 Jul 2023 16:31:44 +0000
Message-ID: <201189.c1646883723@nixpkgs.nixlore.dev>
In-Reply-To: <201189@nixpkgs.nixlore.dev>
References: <201189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201189#issuecomment-1646883723
X-GitHub-Login: AriFordsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zoranbosnjak It seems the working workaround is to add these lines:
```
Environment=NIX_GIT_SSL_CAINFO=/etc/ssl/certs/ca-certificates.crt
Environment=NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
```

To the `[Service]` section of `/etc/systemd/system/nix-daemon.service` and then restarting the machine.

This ensures that derivations that are built under the Nix daemon process get the correct environment variables.

Source: https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-918216461
