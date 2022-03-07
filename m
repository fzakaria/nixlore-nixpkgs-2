From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin requires gtk2
Date: Mon, 07 Mar 2022 21:52:04 +0000
Message-ID: <163101.c1061173606@nixpkgs.nixlore.dev>
In-Reply-To: <163101@nixpkgs.nixlore.dev>
References: <163101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163101#issuecomment-1061173606
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix why-depends 'nixpkgs/98bb5b77c8c#firefox-bin' 'nixpkgs/98bb5b77c8c#gtk2'
/nix/store/6g8za142kb84b1w5q4p95ppaax3pv98s-firefox-bin-97.0
    └───/nix/store/m3vx51rkxj8n6dpykk8z5nzd2k18ps2a-gtk+-2.24.33
❯ nix why-depends 'nixpkgs/98bb5b77c8c#firefox-bin' 'nixpkgs/98bb5b77c8c#gtk3'
/nix/store/6g8za142kb84b1w5q4p95ppaax3pv98s-firefox-bin-97.0
    └───/nix/store/gm9zbw0aanbx1jq6rwjmzd9d5h62kkrc-gtk+3-3.24.31
```
I can reproduce this for your commit, but cannot reproduce with current master, potentially it was fixed, can you confirm?

```
❯ nixos-version
22.05pre352357.98bb5b77c8c (Quokka)
❯ nix why-depends 'nixpkgs#firefox' 'nixpkgs#gtk2'
'/nix/store/x8wmlcy4mgr64r9pg0p1n6silixw0m83-firefox-97.0.2' does not depend on '/nix/store/hzf8pp6ddxfqif209s07iyjdy43gkmvw-gtk+-2.24.33'
❯ nix why-depends 'nixpkgs#firefox' 'nixpkgs#gtk3'
/nix/store/x8wmlcy4mgr64r9pg0p1n6silixw0m83-firefox-97.0.2
    └───/nix/store/38s9harni8shwjfl4m4x1z94niz6cqj7-gtk+3-3.24.31
```
