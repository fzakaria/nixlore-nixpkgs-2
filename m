From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/syncthing: turn into RFC42 style settings
Date: Mon, 22 May 2023 13:58:40 +0000
Message-ID: <233386.c1557271238@nixpkgs.nixlore.dev>
In-Reply-To: <233386@nixpkgs.nixlore.dev>
References: <233386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233386#issuecomment-1557271238
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does syncthing handle `null` values?

it should ignore them because they are invalid. Since I couldn't find anything in the docs I just tested this manually:

I first took the default config and looked at the value options.limitBandwidthInLan: which is false.

I dumped the config, changed the value to null, PUT the new config, was still false. then I changed it to true, PUT it, was true afterwards, after PUTing null again it was still true. So this seems like the perfect behavior for us


We should probably take care when introducing options in settings.options which could take null as a valid value. but right now thats not the case. We could also filter the nix null values before converting them to JSON
