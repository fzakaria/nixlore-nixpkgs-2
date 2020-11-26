From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start Jetbrains GoLand, but PHPStorm and PyCharm starts normally!
Date: Thu, 26 Nov 2020 10:06:03 +0000
Message-ID: <104935.c734202820@nixpkgs.nixlore.dev>
In-Reply-To: <104935@nixpkgs.nixlore.dev>
References: <104935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104935#issuecomment-734202820
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're on nixos-20.03 aren't you. I was able to get the same crash with

```
nix-shell -p jetbrains.goland -I nixpkgs=channel:nixos-20.03
```

It's been updated in nixos-20.09 and nixos-unstable so if upgrading is an option that could help, if it's not you could only pull in goland from a newer channel. I don't know if they're doing backports for 20.03 or not.

For posterity this is what I was about to send before I figured that out

> What version of NixOS and channel are you using? something like 
> 
> `nix-shell -p nix-info --run "nix-info -m"`
> 
> it might already be fixed in -unstable
> I noticed in the logs:
> ```
> /nix/store/9qrribgwayk5mbgjrkf7b6mi1wmg6r64-jetbrains-jdk-11.0.6-b774/lib/openjdk
> ```
> but on nixos-unstable I have this (and it launched):
> ```
> copying path '/nix/store/ri5mwh3kw3nrqqkkv66j3hgggy7n9wpy-jetbrains-jdk-11.0.7-b64' from 'https://cache.nixos.org'...
> copying path '/nix/store/wxphd9n7pw6h03wbww7bgx5a25zylxfh-goland-2020.2.3' from 'https://cache.nixos.org'...
> ```
> it was updated earlier this month and there was [another update today into master](https://github.com/NixOS/nixpkgs/commit/aeb6d3edabac649352ad8b163cecb66f71dcc055)
> 
> I think all 3 of those worked for me.
