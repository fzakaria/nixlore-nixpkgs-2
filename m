From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: Setting B2 credentials in `targetUrl` property without logging them to systemd
Date: Mon, 31 Oct 2022 12:08:14 +0000
Message-ID: <127844.c1296992627@nixpkgs.nixlore.dev>
In-Reply-To: <127844@nixpkgs.nixlore.dev>
References: <127844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127844#issuecomment-1296992627
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> even if the nixos module ends up executing this shell script: `duplicity verb $MY_URL` then $MY_URL gets leaked through /proc (any process can obtain it the same way htop does). So the only safe way to pass a password to duplicity is through the FTP_PASSWORD environment variable.

thanks for pointing that out. this is about more than just the password field (i.e. application key) though. i can't convince myself that having the key ID and bucket name be public is entirely benign. since i share my nix config publicly, those fields would be public to the world without some patching: narrowing that to just those with access to the machine is at least an improvement, if imperfect.

reading the manpage, i see no way to pass the key id or bucket name other than as CLI params -- except that _maybe_ one could (ab)use the `multi:///path/to/config.json` multi-backend protocol and thereby place the actual b2 URL on-disk in `config.json` where it should see less exposure.

<https://duplicity.gitlab.io/stable/duplicity.1.html#a-note-on-multi-backend>
