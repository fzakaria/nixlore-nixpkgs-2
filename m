From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Sun, 17 Mar 2024 17:17:41 +0000
Message-ID: <256638.c2002544393@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#issuecomment-2002544393
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke bcache during install (nixosTests.installer.bcache); `grep(!qr#dev/bcachefs.*#, @bcacheDevices)` is equivalent to 
`grep(!true, @bcacheDevices)`, because the `qr` operator returns a regex operator, rather than matching against `$_`.
