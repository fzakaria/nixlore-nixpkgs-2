From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Nixpkgs execution bit sensitivity
Date: Fri, 13 Oct 2023 00:09:46 +0000
Message-ID: <260672.c1760562365@nixpkgs.nixlore.dev>
In-Reply-To: <260672@nixpkgs.nixlore.dev>
References: <260672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260672#issuecomment-1760562365
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As commented in Matrix, I'm not sure that using `ntfs3` is necessarily enough, even if it works for you, for now, or for the test case.

If there are any legitimate files that should be executable and included in the hash, they will likely break. You could appiy the test above on ntfs3 and see what happens after a `chmod +x test`.

There are other traps lurking too, like case-insensitivity and reserved names. I suspect there are enough edge-cases here that the documentation should be more broadly "don't use ntfs" regardless of driver.
