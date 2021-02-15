From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: enable option
Date: Mon, 15 Feb 2021 19:52:21 +0000
Message-ID: <112332.r590724487@nixpkgs.nixlore.dev>
In-Reply-To: <112332@nixpkgs.nixlore.dev>
References: <112332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112332#pullrequestreview-590724487
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Adding the enable option is a good thing, as I said. Have a formal approval.

If the script isn't useful or good, then what's the point of having it in the first place. Here's a few thoughts I've had during our time relying on it at work.

I think the idea behind it is a good one (add some channels, deploy a nix expression), but the current implementation is somewhat lacking.

It might not be desirable to run `nixos-rebuild` every time the server boots, for various reasons.

Updating instance meta-data is cumbersome and can't be done while the instance is running, so updating the deployed nix expression is harder than it needs to be.

This unit should also arguably be an opt-in rather than a default when importing the `amazon-image` profile.

For your particular use case, you can just add an ad-hoc systemd unit that does whatever it is you need done. No need to mess with `amazon-init` other than disabling it.

And if you'll forgive a little shilling, if you happen to be looking for better ways to deploy server configurations, why not have a look at [deploy-rs](https://github.com/serokell/deploy-rs/)?

Reviewed-by: mkaito <mkaito@users.noreply.github.com>
