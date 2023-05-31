From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [nixos/stunnel]: Add globalConfig and switch to freeform for servers/clients
Date: Wed, 31 May 2023 23:09:14 +0000
Message-ID: <130964.c1571080698@nixpkgs.nixlore.dev>
In-Reply-To: <130964@nixpkgs.nixlore.dev>
References: <130964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130964#issuecomment-1571080698
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I opened PR #235224 today and didn't see this one it seems, so quickly throwing in some infos here.

The freeform part is probably obsolete with 131399effb405114449d7777da650d0977931178, and #235224 (shameless plug) would switch over to using the `INIWithGlobalSection` generator, the `globalSection` option of which could be exposed via freeform [by merging the *globalSection* value with a user-provided one](https://github.com/NixOS/nixpkgs/pull/235224/files#diff-203a26a16efebbde6795ff8db36435c39b6a75b4a2436165ada441426a4ba726R174) (making user-provided options win over provided ones). The notes section of said pull request has some more input on changing the interface in general though.

When it comes to maintainership, if transfer of such is desired, it'd probably be good to have that change in there too. I myself sadly don't have the capacity/reliability to act as a maintainer at the moment.
