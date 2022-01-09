From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 07:46:24 +0000
Message-ID: <154051.c1008246874@nixpkgs.nixlore.dev>
In-Reply-To: <154051@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#issuecomment-1008246874
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we insert the msa client-id in the buildprocess without referencing to the upstream client-id? Maybe with some kind of regex replacement actually referencing the field name and not its upstream value?

I am unsure if microsofts terms and services would allow for that: they treat the msa client-ids as secrets. If polymc decides to bake theirs into their repo it is their decision but I feel we should not needlessly replicate that attitude.

A more practical reasoning might be, that replacing a particular client-id will break (probably without any errors and thus no one noticing) when the upstream value changes.
