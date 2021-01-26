From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i3-dmenu-desktop no longer works
Date: Tue, 26 Jan 2021 13:09:15 +0000
Message-ID: <110852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110852
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a recent upgrade on unstable, I can no longer launch apps using i3-dmenu-desktop. I get the following error message when invoking it from the console:

### Steps to reproduce

```
$ i3-dmenu-desktop 
/nix/store/qq2bc9dlmxyjavn4n02lbrivvnqqx9b2-mpv-with-scripts-0.33.0/share/applications/mpv.desktop is encountered a second time at /nix/store/0akzg9fx7yi2cgzlxs41fymprnnjvcrm-perl-5.32.0/lib/perl5/5.32.0/File/Find.pm line 79.
```

I think it's complaining because I've installed mpv both in my system profile and in my user profile. However, this used to work just fine.

## Technical details

Last commit known to work: b333263534e
This commit definitely doesn't work: de121de16ef

Unfortunately, bisecting is not easy as it requires installing the entire system (it is technically possible though...)

There was a big CPAN update on dec 13 (cc @stigtsp). Maybe related?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110852
