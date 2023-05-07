From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 07 May 2023 11:34:46 +0000
Message-ID: <226006.c1537417813@nixpkgs.nixlore.dev>
In-Reply-To: <226006@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#issuecomment-1537417813
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my view on things, @vcunat :)

The `gnupg` package is intended for the current version of gnupg, i.e. 2.4.1 as of this writing, and depends on the current version of `libgcrypt`, i.e. 1.10.2. Neither have known vulnerabilities in their derivation and should be installable by default. 

The `gnupg22` package is for the Long Term Support (LTS) version of gnupg, currently 2.2.41, and that I've made it depend on the LTS version of libgcrypt, i.e. `libgcrypt_1_8`, currently 1.8.10, which specifies the known vulnerability [CVE-2018-12437].

`nix run nixpkgs#gnupg -- --version` works for me where as the `gnupg22` package requires `/usr/bin/env NIXPKGS_ALLOW_INSECURE=1 nix run nixpkgs#gnupg22 --impure -- --version`. Is that different for you?

As stated in the `libgcrypt_1_8` derivation [CVE-2018-12437] is about [libtomcrypt](https://github.com/libtom/libtomcrypt).

As the initial author of the `libgcrypt_1_8` derivation I've added [CVE-2018-12437] as a known vulnerability as that CVE came up for me while investigating the state of libgcrypt 1.8.10 (unfortunately I have no notes with futher details on that).

Maybe you could help and have a look at [CVE-2018-12437] to verify that that CVE is indeed unrelated to libgcrypt 1.8.10, which would allow us to remove the known vulnerability from the libgcrypt derivation and make `gnupg22` also installable by default.

In case [CVE-2018-12437] _is indeed_ related to libgcrypt I'm uncertain at the moment what the best way forward would be.

[CVE-2018-12437]: https://www.opencve.io/cve/CVE-2018-12437
