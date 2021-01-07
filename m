From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 04:34:54 +0000
Message-ID: <108625.c755877570@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#issuecomment-755877570
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not quite sure what about the gamma configuration though, it looks like it needs an external dependency (gammastep) to work

`gamma-day` and `gamma-night` are available in `redshift`: https://github.com/jonls/redshift/blob/master/redshift.conf.sample#L39-L40.

BTW, `gammastep` (https://gitlab.com/chinstrap/gammastep/) is a fork of `redshift` that supports Wayland, not a dependency of `redshift`. It supports pretty much the same settings. It is the recommended fork for `sway` (AFAIK) after `redshift-wlr` was abandoned.

Edit: Looking at gamma, never knew it supported `gamma-{day,night}=0.8:0.7:0.8` format (that is, one for each RGB color, I always used the single float version). I will change this later to support `with types; (either float str)`, maybe someone will want to use it that way.
