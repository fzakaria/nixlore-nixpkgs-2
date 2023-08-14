From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Should `security.pki.caCertificateBlacklist` warn instead of error when encountering certificates not in the trust store?
Date: Mon, 14 Aug 2023 09:16:06 +0000
Message-ID: <249080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249080
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

You can use [security.pki.caCertificateBlacklist](https://search.nixos.org/options?channel=23.05&show=security.pki.caCertificateBlacklist&from=0&size=50&sort=relevance&type=packages&query=caCertificateBlacklist) to opt out of importing certain certificates from Mozilla's trust store. This is a very useful option for people who want to be extra cautious.

However, if a certificate that's on the blocklist gets removed by upstream (which is quite common, the lesser-known and lesser-trustworthy CAs are both the most likely to get blocklisted and to get removed upstream), the module will give a build error like this:

```
Certs in blocklist but not in cert store: {'Hongkong Post Root CA 1'}
```

In practice, this has some quite regrettable consequences. Folks who are proactive about CA management are punished by frequent breakage when they update nixpkgs. Worse: if you then remove those CAs from the blocklist, everything builds fine, but if the CAs are re-added to the original trust store (for instance because you downgraded nixpkgs again) you will silently start trusting them again! It is also highly inconvenient for anybody trying to write re-usable NixOS modules using this option that are supposed to work on several NixOS releases.

I think it would be much better if this was a warning, not a build error.

This behavior is inherited from `buildcatrust`: https://github.com/lukegb/buildcatrust/blob/2f613c36ddb3d0e032d2e145fe05bc4c7eb3d7d9/buildcatrust/cli.py#L128
Therefore, we might have to carry more patches for that if we want to change it.

### Notify maintainers

This module doesn't seem to have any maintainers declared.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249080
