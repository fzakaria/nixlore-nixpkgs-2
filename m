From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Thu, 01 Sep 2022 10:05:16 +0000
Message-ID: <188228.c1234053682@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1234053682
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the link to the upstream bug. Seeing there is a fix already, here is a solution to apply the patch via overlay, I have tested it and it works:

```
final: prev:

{
  gnupg = prev.gnupg.overrideAttrs (old:
    if old.version == "2.3.7" then {
      patches = old.patches ++ [
        (final.fetchpatch {
          name = "fix-yubikey.patch";
          url =
            "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=patch;h=f34b9147eb3070bce80d53febaa564164cd6c977;hp=95651d1a4fec9bc5e36f623b2cdcc6a35e0c30bb";
          sha256 = "sha256-KD8H6N9oGx+85SetHx1OJku28J2dmsj/JkJudknCueU=";
        })
      ];
    } else
      { });
}
```

Edit:
Updated the URL and hash to avoid unhelpful code snippet.
