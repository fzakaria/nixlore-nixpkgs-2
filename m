From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: RFC42-ize
Date: Wed, 04 Jan 2023 14:35:16 +0000
Message-ID: <201907.r1235878983@nixpkgs.nixlore.dev>
In-Reply-To: <201907@nixpkgs.nixlore.dev>
References: <201907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201907#pullrequestreview-1235878983
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> parse the old config

I'd rather stay away from trying to parse this half-specified format. At least it certainly isn't TOML.

AFAICT we're breaking BC in three ways:
- changing `jails`' type. I think we can just append the string configurations to the end of the generated file, with appropriate section headers?
- removing `daemonConfig`. Merging both options seems nontrivial, and ensuring that only one of them is set would conflict with one of my suggestions below. Since the daemon config file seems to define core stuff that usually shouldn't be changed, maybe a simple `mkRemovedOptionModule` is acceptable here.
- changing `bantime-increment.factor`'s type, see suggestion below

For what it's worth (not much I'm afraid), here's what the RFC has to say about backwards compatibility: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#backwards-compatibility-with-existing-modules

Also a rudimentary test would be nice. I ran into the `null` thing below as soon as I tried creating a jail...
