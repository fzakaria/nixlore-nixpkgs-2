From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot-master: support reporters, migrate away from status
Date: Thu, 18 Jun 2020 15:08:00 +0000
Message-ID: <91043.c646082141@nixpkgs.nixlore.dev>
In-Reply-To: <91043@nixpkgs.nixlore.dev>
References: <91043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91043#issuecomment-646082141
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, while this should go into the `services` key, it's [labelled in the docs as "Reporters"](http://docs.buildbot.net/current/manual/configuration/reporters.html), so IMHO we should keep calling the NixOS attribute `reporters`.

If upstream some day decides to put more than `Reporters` in `services`, we can still do this transparently, but if we call this `services` now I'd assume it'd become a mess.

I gave this a spin, and Buildbot successfully picked up the reporter I defined in `services`, so LGTM.
