From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 07 May 2023 15:48:05 +0000
Message-ID: <226006.c1537474358@nixpkgs.nixlore.dev>
In-Reply-To: <226006@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#issuecomment-1537474358
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit more research the vulnerability for libtomcrypt, described in [CVE-2018-12437], i.e. _"memory-cache side-channel attack on ECDSA signatures, aka the Return Of the Hidden Number Problem or ROHNP"_, was also described for libgcrypt <1.8.3 in [CVE-2018-0495].

Given that the `libgcrypt` package in Nix is version 1.8.10 the [CVE-2018-12437] to be can be removed from the libgcrypt package.

Unfortunately [searching through the libgcrypt related CVEs](https://cve.mitre.org/cgi-bin/cvekey.cgi?keyword=libgcrypt) [CVE-2021-40528] seems to be affecting libgcrypt 1.8.10.

From my point of view [CVE-2018-12437] should be replaced by [CVE-2021-40528] in the known vulnerabilities of the `libgcrypt` package.

Another path forward in this situation could be to make the `gnupg22` package depend on `libgcrypt` rather than `libgcrypt_1_8` by default. This would allow `gnupg22` to be installed by default and enable folks requiring `gnupg22` with `libgcrypt_1_8` to install it with `NIXPKGS_ALLOW_INSECURE=1`.

What do you think, @vcunat?

[CVE-2018-12437]: https://www.opencve.io/cve/CVE-2018-12437
[CVE-2018-0495]: https://www.opencve.io/cve/CVE-2018-0495
[CVE-2021-40528]: https://www.opencve.io/cve/CVE-2021-40528
