From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: fix systemd start rate-limits
Date: Wed, 09 Sep 2020 14:07:29 +0000
Message-ID: <97512.c689586783@nixpkgs.nixlore.dev>
In-Reply-To: <97512@nixpkgs.nixlore.dev>
References: <97512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97512#issuecomment-689586783
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This contributes to #45785, right?

Independently, could you confirm whether

> These have been broken since 2016

is really true? In https://github.com/NixOS/nixpkgs/issues/45785#issuecomment-612268015 I found that systemd did not remove `serviceConfig.StartLimitIntervalSec` -- its legacy usage is still supported, but undocumented. But I don't know if that's really the case for the burst option. As the other one is not documented, you may not get the answer from the documentation, but only from the code (or trying it).
