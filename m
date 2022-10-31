From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: Setting B2 credentials in `targetUrl` property without logging them to systemd
Date: Mon, 31 Oct 2022 11:28:49 +0000
Message-ID: <127844.c1296952962@nixpkgs.nixlore.dev>
In-Reply-To: <127844@nixpkgs.nixlore.dev>
References: <127844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127844#issuecomment-1296952962
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even if the nixos module ends up executing this shell script: `duplicity verb $MY_URL` then $MY_URL gets leaked through /proc (any process can obtain it the same way htop does). So the only safe way to pass a password to duplicity is through the FTP_PASSWORD environment variable.
