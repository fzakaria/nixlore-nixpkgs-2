From: "jtremesay" <jtremesay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error when setting console keymap to fr-bepo
Date: Sat, 23 Jul 2022 20:50:20 +0000
Message-ID: <182631.c1193186757@nixpkgs.nixlore.dev>
In-Reply-To: <182631@nixpkgs.nixlore.dev>
References: <182631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182631#issuecomment-1193186757
X-GitHub-Login: jtremesay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround: use `i18n.extraLocaleSettings.LC_ALL` instead of `i18n.defaultLocale`

```
  #i18n.defaultLocale = "en_US.utf8";

  i18n.extraLocaleSettings = {
    LC_ALL = "en_US.utf8";
  };
  console.keyMap = "fr-bepo";
```

I don't know how bad of an idea it is, but hey, I have my keymap.
