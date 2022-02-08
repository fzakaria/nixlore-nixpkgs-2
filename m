From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sssd + AD/LDAP stopped working after update to 21.11 or unstable due to misconfigured SASL
Date: Tue, 08 Feb 2022 17:55:23 +0000
Message-ID: <157803.c1032899474@nixpkgs.nixlore.dev>
In-Reply-To: <157803@nixpkgs.nixlore.dev>
References: <157803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157803#issuecomment-1032899474
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs.overlays = [  (self: super: {
  cyrus_sasl = super.cyrus_sasl.overrideAttrs (oldAttrs: {
    patches = oldAttrs.patches ++ [ (self.fetchpatch { # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1003355
      name = "autoconf-270-fix.patch";
      url = "https://sources.debian.org/data/main/c/cyrus-sasl2/2.1.27+dfsg2-3/debian/patches/0033-autoconf-270-fix.patch";
      sha256 = "sha256-ms0nf7SrKzm6HInz7PT0qNdehxucJDGsxMRqvinhmf0=";
    }) ];
  });
}) ];
```
