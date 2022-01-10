From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Mon, 10 Jan 2022 19:43:02 +0000
Message-ID: <150837.c1009281314@nixpkgs.nixlore.dev>
In-Reply-To: <150837@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#issuecomment-1009281314
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more investigation I merged two PRs while addressing concerns above. Mainly we still fully support both legacy login via metadata (if `users.mutableUsers = true`) and OS Login. I added another patch for guest-agent, allowing to disable some parts of `accounts` daemon that produced errors. With that we now have clean logs without any errors.

While testing I discovered that OS Login test started to fail on newer unstable and *sometimes* on development machines I tested it on. Turns out we don't always start nscd daemon, which is required for successful OS Login. I split the fix into a separate PR coming soon.

Keep in mind that `nixos.patch` here is temporary; I intend to submit both patches to upstream in the coming days, but you can already start reviewing this new patchset.
