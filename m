From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `security.pki.caCertificateBlacklist` warn instead of error when encountering certificates not in the trust store?
Date: Sun, 01 Nov 2026 20:04:45 +0000
Message-ID: <249080.c6563179501@nixpkgs.nixlore.dev>
In-Reply-To: <249080@nixpkgs.nixlore.dev>
References: <249080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-6563179501
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am reopening this because this isn't really a workable situation: **It breaks automatic security updates.**

I used `security.pki.caCertificateBlacklist` to mitigate the eMudhra CA compromise

* https://github.com/NixOS/nixpkgs/issues/576485

only to notice some days later that this build error `Certs in blocklist but not in cert store: {'emSign ECC Root CA - G3'}` completly broke `system.autoUpgrade` and thus stopping ALL security updates of my servers, including the fix for [CVE-2026-98432](https://atlasum.net/blog/cve-2026-98432-linux-ipv4-tcp-uaf), the Linux IP options remote code execution bug ([nixpkgs tracker](https://github.com/nixos/nixpkgs/issues/581322)).

This drawback of `caCertificateBlacklist` was separately noticed in:

* https://github.com/nix-darwin/nix-darwin/pull/1876
  * The workaround presented in there, `lib.optionals (lib.versionOlder pkgs.cacert.version "3.131.1") [ ... ]` is not a general solution because it requires that a new version to compare against must already be released and known.

---

No other blacklisting system I am aware of behaves like this, e.g. if you blacklist a kernel module, it'll not break your kernel from booting if that module doesn't exist.

I understand the desire to not typo the name, but killing NixOS's main security update mechanism for it is the wrong tradeoff.

If available at all, such a breaking mechanism should have the behaviour in the name, e.g. `caCertificateBlacklistFailOnNonexistent`, and the NixOS option description of that should make very clear how using it will break the system build in the future.

Then `caCertificateBlacklist` itself should ignore nonexistent one, and perhaps output a `nss-cacert` package-build-time warning, instead of an error.
