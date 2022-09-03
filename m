From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Sat, 03 Sep 2022 17:30:07 +0000
Message-ID: <188228.c1236168755@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1236168755
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
(final: prev: {
  gnupg = prev.gnupg.overrideAttrs (old: if old.version == "2.3.7" then {
    patches = old.patches ++ [(final.fetchpatch {
      name = "fix-yubikey.patch";
      url = "https://gist.githubusercontent.com/GoldsteinE/529ebe029af14d43b4cf4cbb521b9869/raw/6b9415160a40dd4c6517831416e29c5d70971743/gpg.patch";
      sha256 = "sha256-KD8H6N9oGx+85SetHx1OJku28J2dmsj/JkJudknCueU=";
    })];
  }
  else {});
})
```
fixes the issue (I reuploaded patch to Gist for URL stability).
