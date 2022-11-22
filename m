From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Tue, 22 Nov 2022 22:37:14 +0000
Message-ID: <201951.c1324328964@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1324328964
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is fine, [FreeBSD](https://www.freshports.org/x11-fonts/noto-basic) does this, as have some [Manjaro users](https://www.reddit.com/r/ManjaroLinux/comments/i2war8/which_noto_fonts_are_really_required_by_the_system/) in search of smaller install sizes. I would call it `noto-fonts-latin` though to make clear that it only works for English-speaking users and a few other lucky alphabets. The fonts included aren't really the base of anything, it's just that the Latin alphabet is super common. Per [WP](https://en.wikipedia.org/wiki/Languages_used_on_the_Internet#Content_languages_for_websites) Latin is something like 90% of websites, while CJK is 4%, Arabic is 1%, and others less.

The other possibility I'll mention for posterity is to install all the fonts as before, but to use fontconfig magic to merge all the fonts into one font entry. Fedora does this for [Droid](https://koji.fedoraproject.org/koji/buildinfo?buildID=2012353) with a [complex Python script](https://pagure.io/fonts-rpm-macros/blob/main/f/bin/gen-fontconf), that generates entries like the following:
```xml
  <match target="scan">
    <test name="fullname">
      <string>Droid Sans Armenian</string>
    </test>
    <test name="family">
      <string>Droid Sans Armenian</string>
    </test>
    <test name="style">
      <string>Regular</string>
    </test>
    <edit name="fullname" mode="prepend">
      <string>Droid Sans</string>
    </edit>
    <edit name="family" mode="prepend">
      <string>Droid Sans</string>
    </edit>
    <edit name="fontversion">
      <int>9</int>
    </edit>
  </match>
```
I think it would work pretty well for the common case of specifying "Noto Sans" and having all symbols available. I think it also uses the correct font if a document specifies a specific font like "Noto Sans Sinhala" - it just doesn't allow selecting that font. I don't know if this fits your requirements since it doesn't save any disk space.
