From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Blockers for dropping the unsupported LibreSSL 3.4
Date: Mon, 13 Feb 2023 19:20:25 +0000
Message-ID: <216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216207
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

LibreSSL 3.4 is no longer supported upstream. It became unsupported on October 14th 2022, one year after [the corresponding OpenBSD release](https://www.openbsd.org/70.html). At the time of writing, 3.5 and 3.6 are both supported. [Both branches recently had a security update](https://github.com/NixOS/nixpkgs/pull/216202) that fixes a serious vulnerability:

> A malicious certificate revocation list or timestamp response token would allow an attacker to read arbitrary memory.

I suspect (but haven’t verified) that this vulnerability is present in LibreSSL 3.4. It is time to remove it from Nixpkgs. However, there are some packages that still depend on it.

### FoundationDB

`foundationdb{52,52,60,61}` all depend on `libressl_3_4`. I tried building `foundationdb61` against `libressl_3_5` and `libressl_3_6`, but both fail. I don’t see any packages that depend on `foundationdb`, so I think we could remove the older versions, if we can first update FoundationDB to a version that is compatible with a more recent LibreSSL release. Maybe #215336 will be sufficient for this.

Alternatively, we might patch FoundationDB. The compilation errors are about an incomplete type for which only a forward declaration is known. I haven’t looked into it deeply but it may be easy to fix.

@thoughtpolice, @lostnet, as the maintainers of `foundationdb`, what are your thoughts on this?

### <del>ovftool</del>

This has been addressed by #214663.

Original comment
The other package that explicitly depends on LibreSSL 3.4 is `ovftool`. This is a proprietary package so I couldn’t test if it is compatible with a more recent LibreSSL release, it might actually be.

@numinit, @WolfangAukang, as the maintainers of `ovftool`, could you try and see if it is compatible with a newer LibreSSL release?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216207
