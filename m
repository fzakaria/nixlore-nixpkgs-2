From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.debugpy
Date: Thu, 16 Mar 2023 00:26:14 +0000
Message-ID: <221359.c1471023299@nixpkgs.nixlore.dev>
In-Reply-To: <221359@nixpkgs.nixlore.dev>
References: <221359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221359#issuecomment-1471023299
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot I was running this in the background :sweat_smile:  - tracked it down to the [etils 0.9.0 -> 1.0.0 update](https://github.com/NixOS/nixpkgs/pull/218614/commits/a029159e51322101647bb56fb6c53227235fdc13):

```
Bisect Log:
git bisect start 'a86610144f60e8a54f12a75f2ca0ad62e2a5b7fa' 'c34e72182fa2a19a471014b849430b84fdedfb3d'
a86610144f60 bad Merge #219444: staging-next 2023-03-04
c34e72182fa2 good Merge pull request #221295 from fabaff/sqlfluff-bump

git bisect bad e31511712473af7374b9c09609f4b1d7e2980a4b
e31511712473 bad python3Packages.pyglet: 2.0.2.1 -> 2.0.4

git bisect good 87bfed87336d693fcf2de10c9a1861ea4d6ca6ae
87bfed87336d good Merge pull request #218582 from trofi/gnumake-update

git bisect good 75dcf915a22b01b026fae9a2fb3ed2fd7de2d96e
75dcf915a22b good python3Packages.enaml: 0.15.2 -> 0.16.0

git bisect bad 7d5be92d554de6364a6c4adb2742516090fe672c
7d5be92d554d bad python3Packages.lightning-utilities: 0.5.0 -> 0.7.1

git bisect bad 455b6196b403801e52609c20b347a925d013dad3
455b6196b403 bad python3Packages.hupper: 1.10.3 -> 1.11

git bisect bad c4d04911307b7bdaea79801f0fb38b4a7e296c8a
c4d04911307b bad python3Packages.googleapis-common-protos: 1.57.0 -> 1.58.0

git bisect bad e62ffcde66fbc30662e9b7d6844250e4b2d99439
e62ffcde66fb bad python3Packages.flask-admin: 1.6.0 -> 1.6.1

git bisect bad 6e091eb459a15474165f9475f7dfdc90f487cc5b
6e091eb459a1 bad python3Packages.faker: 15.3.4 -> 17.3.0

git bisect bad 22d99610ac1b7c286b83896620add82c409a7520
22d99610ac1b bad python3Packages.ezyrb: 1.3.0.post2212 -> 1.3.0.post2302

git bisect bad a029159e51322101647bb56fb6c53227235fdc13
a029159e5132 bad python3Packages.etils: 0.9.0 -> 1.0.0

git bisect bad a029159e51322101647bb56fb6c53227235fdc13
# first bad commit: [a029159e51322101647bb56fb6c53227235fdc13] python3Packages.etils: 0.9.0 -> 1.0.0
```
