From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Thu, 06 Aug 2020 13:01:17 +0000
Message-ID: <91518.c669912128@nixpkgs.nixlore.dev>
In-Reply-To: <91518@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#issuecomment-669912128
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use the following for Delicious font; if you don't use the `toDelete` field, then based on which stars align, you may get Delicious Small caps as the applicable font when you just say, "Delicious", or worse Delicious Heavy.

What would this mean for people who actually want to use Delicious SmallCaps or Delicious Heavy? Would you put them in a completely separate package?

I was wondering whether a font package could have multiple-outputs, e.g. `delicious.regular`, `delicious.heavy`, `delicious.smallcaps`. As far as I'm aware output names are technically just arbitrary: the fact that many functions and derivations treat outputs like `bin`, `lib`, and `dev` specially doesn't stop you creating your own outputs. I don't know whether this would be considered undesirable abuse of multiple outputs.

However, I think only installing some of the styles available is at best a workaround. Ideally we should try to fix the actual issue. I found [this](https://eev.ee/blog/2015/05/20/i-stared-into-the-fontconfig-and-the-fontconfig-stared-back-at-me/), which is an interesting exploration of some of the complexities of fontconfig font matching. Maybe we can work out why fontconfig is choosing the wrong style from the delicious family and either patch the delicious files to correct the metadata (if that is the issue), or add something to `/etc/fonts/conf.d/*` to nudge fontconfig in the right direction.
