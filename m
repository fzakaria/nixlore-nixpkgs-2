From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/picom: add useLocalConfig option
Date: Sun, 12 Jun 2022 04:01:42 +0000
Message-ID: <176373.c1153064670@nixpkgs.nixlore.dev>
In-Reply-To: <176373@nixpkgs.nixlore.dev>
References: <176373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176373#issuecomment-1153064670
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a read for RFC 0042,  indeed I can't say it's a negative for that context. ( I was not aware of the `setting` is a general  pattern  before). will close this PR.

back to the `configFile`, any suggestion for the pattern I should follow?  asking as seems it's different strategy between  non-x11 and x11 packages:

 e.g. loki must use an exist config either from `configFile` or `cfg.configuration`
https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/nixos/modules/services/monitoring/loki.nix#L102 

and the x11 package like  bspwm just rely on bspwm itself to search the config file in `$HOME` folder if no `configFile`: in there
 https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/nixos/modules/services/x11/window-managers/bspwm.nix#L62
