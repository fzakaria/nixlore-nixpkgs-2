From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: selector 'glibc-locales' matches no derivations
Date: Sat, 30 Jul 2022 19:25:14 +0000
Message-ID: <183960.c1200281118@nixpkgs.nixlore.dev>
In-Reply-To: <183960@nixpkgs.nixlore.dev>
References: <183960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183960#issuecomment-1200281118
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that `en_AT.UTF-8` exists?

It's not included in glibc as far as I can tell:
```
 env -i LOCALE_ARCHIVE=(nix eval --raw nixpkgs#glibcLocales)/lib/locale/locale-archive locale -a | rg en_AT
(0|1) 

 env -i LOCALE_ARCHIVE=(nix build --no-link --print-out-paths github:nixos/nixpkgs/nixos-22.05#glibcLocales)/lib/locale/locale-archive locale -a | rg en_AT
(0|1) 

 env -i LOCALE_ARCHIVE=(nix build --no-link --print-out-paths github:nixos/nixpkgs/nixos-21.11#glibcLocales)/lib/locale/locale-archive locale -a | rg en_AT
(0|1) 
```

As an aside, you don't need to configure `LANG` in `extraLocaleSettings` as that's what's set by defining `defaultLocale`. You also probably do not want `en_US` without the `.UTF-8`, as, unless I'm mistaken, that should be the old `ISO-8859-1` locale.

Edit: I do see that there are some translations for it in some packages:
```
(0|1)  nix-locate en_AT
(sparrow.out)                                       873 r /nix/store/55mgc3kgq7vyhcynymfk47s4kin9cgy7-jdk-modules/modules/jdk.localedata/sun/text/resources/cldr/ext/FormatData_en_AT.class
snipe-it.out                                        327 r /nix/store/cya4sc5sd8mvfb7vxd7xxj6b36x4ggb8-snipe-it/vendor/nesbot/carbon/src/Carbon/Lang/en_AT.php
python39Packages.nototools.out                    1,150 r /nix/store/n2lkcw8v22nklyg0kwfc62lv7n6zwyrp-python3.9-nototools-0.2.16/lib/python3.9/site-packages/third_party/cldr/common/main/en_AT.xml
python39Packages.nototools.out                    1,150 r /nix/store/n2lkcw8v22nklyg0kwfc62lv7n6zwyrp-python3.9-nototools-0.2.16/third_party/cldr/common/main/en_AT.xml
python39Packages.babel.out                        1,200 r /nix/store/bx5q3mpwrb6ni6v1fg9avfhqiz32kxnw-python3.9-babel-2.10.3/lib/python3.9/site-packages/babel/locale-data/en_AT.dat
python310Packages.nototools.out                   1,150 r /nix/store/za8kiwngcv9ahvp1x6rnw525v6cnk238-python3.10-nototools-0.2.16/lib/python3.10/site-packages/third_party/cldr/common/main/en_AT.xml
python310Packages.nototools.out                   1,150 r /nix/store/za8kiwngcv9ahvp1x6rnw525v6cnk238-python3.10-nototools-0.2.16/third_party/cldr/common/main/en_AT.xml
python310Packages.babel.out                       1,200 r /nix/store/q0qygxabzps0m3bn1jy02jihbwn8pwzi-python3.10-babel-2.10.3/lib/python3.10/site-packages/babel/locale-data/en_AT.dat
perl534Packages.DateTimeLocale.devdoc             3,137 r /nix/store/hh3gqp6id05fxkw0qplbz3bkbmq76n70-perl5.34.1-DateTime-Locale-1.28-devdoc/share/man/man3/DateTime::Locale::en_AT.3.gz
perl534Packages.DateTimeLocale.out               10,861 r /nix/store/2b92xmn7d680h7k3xaab9jhj49fnn3wa-perl5.34.1-DateTime-Locale-1.28/lib/perl5/site_perl/5.34.1/DateTime/Locale/en_AT.pod
perl532Packages.DateTimeLocale.devdoc             3,137 r /nix/store/d33r9m413xsfbrkwfmk9xikgvqp8fcpg-perl5.32.1-DateTime-Locale-1.28-devdoc/share/man/man3/DateTime::Locale::en_AT.3.gz
perl532Packages.DateTimeLocale.out               10,861 r /nix/store/9mk09yzdqsgxsvnc55sdywcbw8y036hq-perl5.32.1-DateTime-Locale-1.28/lib/perl5/site_perl/5.32.1/DateTime/Locale/en_AT.pod
(neovide.out)                                       209 r /nix/store/96xiyq6hzwvqny9lnfs85x00s38g2ydn-source/third_party/externals/icu/source/data/curr/en_AT.txt
(neovide.out)                                       209 r /nix/store/96xiyq6hzwvqny9lnfs85x00s38g2ydn-source/third_party/externals/icu/source/data/lang/en_AT.txt
(neovide.out)                                       569 r /nix/store/96xiyq6hzwvqny9lnfs85x00s38g2ydn-source/third_party/externals/icu/source/data/locales/en_AT.txt
(neovide.out)                                       209 r /nix/store/96xiyq6hzwvqny9lnfs85x00s38g2ydn-source/third_party/externals/icu/source/data/region/en_AT.txt
(neovide.out)                                       209 r /nix/store/96xiyq6hzwvqny9lnfs85x00s38g2ydn-source/third_party/externals/icu/source/data/unit/en_AT.txt
(neovide.out)                                       209 r /nix/store/96xiyq6hzwvqny9lnfs85x00s38g2ydn-source/third_party/externals/icu/source/data/zone/en_AT.txt
ibus-engines.typing-booster-unwrapped.out            535 r /nix/store/whpkhsszwix3818spsl3n3xm5rsvryqz-ibus-typing-booster-2.7.5/share/ibus-typing-booster/data/annotations/en_AT.xml
ibus-engines.typing-booster.out                       0 s /nix/store/rw4aiszwcrkh9y1rzh44gss7x3m3y5r4-ibus-typing-booster-2.7.5-with-hunspell/share/ibus-typing-booster/data/annotations/en_AT.xml
grocy.out                                           327 r /nix/store/3gbg17ah609zhf52lz2k6a3m8bh6r99d-grocy-3.3.0/vendor/nesbot/carbon/src/Carbon/Lang/en_AT.php
(gixy.out)                                        1,200 r /nix/store/d0i0k9bjsmfhpj3fbc9yban1vvzq3jiw-python3.10-babel-2.10.3/lib/python3.10/site-packages/babel/locale-data/en_AT.dat
engelsystem.out                                     326 r /nix/store/qvwwmf3ipmw7hk8vb9y1zqmwnv7islrh-engelsystem-3.1.0/share/engelsystem/vendor/nesbot/carbon/src/Carbon/Lang/en_AT.php
bookstack.out                                       327 r /nix/store/y0yhjklb7y4dhsx6g86zw0iqwp7rwddl-bookstack/vendor/nesbot/carbon/src/Carbon/Lang/en_AT.php
```

If you want to use those you should configure the `LANGUAGE` variable.
