From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Thu, 22 Dec 2022 13:07:01 +0000
Message-ID: <207058.c1362816297@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1362816297
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so this is only an issue if `rulesetFile` isn't a storepath? So your usecase where you have the file separately would probably be fixed by doing `networking.nftables.rulesetFile = ./netfilter;` instead of `networking.nftables.rulesetFile = toString ./netfilter;`.

Edit: or maybe `networking.nftables.rulesetFile = "${./netfilter}";`
