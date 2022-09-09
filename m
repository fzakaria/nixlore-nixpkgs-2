From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Fri, 09 Sep 2022 07:47:18 +0000
Message-ID: <188228.c1241625341@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1241625341
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@x10an14 Ah, of course that should be possible as well, then this should work:
```
  # ...
  programs.gpg = {
    enable = true;
    package = pkgs.gnupg.overrideAttrs (old:
      if old.version == "2.3.7" then {
        patches = old.patches ++ [
          (pkgs.fetchpatch {
            name = "fix-yubikey.patch";
            url = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gnupg.git;a=patch;h=f34b9147eb3070bce80d53febaa564164cd6c977;hp=95651d1a4fec9bc5e36f623b2cdcc6a35e0c30bb";
            sha256 = "sha256-KD8H6N9oGx+85SetHx1OJku28J2dmsj/JkJudknCueU=";
          })
        ];
      } else { });
  };
  # ...
```
