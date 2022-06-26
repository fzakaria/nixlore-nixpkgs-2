From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Sun, 26 Jun 2022 12:04:07 +0000
Message-ID: <179159.c1166510942@nixpkgs.nixlore.dev>
In-Reply-To: <179159@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#issuecomment-1166510942
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pyopenssl is marked broken on aarch64-darwin (https://github.com/NixOS/nixpkgs/issues/175875),
but it's no longer recommended for urllib3 (https://github.com/urllib3/urllib3/blob/main/src/urllib3/contrib/pyopenssl.py).
Removing pyopenssl from dependencies on aarch64-darwin will save near 9000 packages.
For reference, Debian make pyopenssl `suggest` for urllib3 (https://packages.debian.org/sid/python3-urllib3),
which means pyopenssl will NOT be installed when installing urllib3.
