From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: only run iso and boot tests on stable branch
Date: Mon, 21 Feb 2022 20:13:25 +0000
Message-ID: <161070.c1047199539@nixpkgs.nixlore.dev>
In-Reply-To: <161070@nixpkgs.nixlore.dev>
References: <161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161070#issuecomment-1047199539
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well anyway, this as-is would not unblock the channel, I believe.  There's the further channel-updating step that copies the relevant ISOs, so we'd have to start there &ndash; after getting some consensus about what "we" actually want.  This PR also does not stop building the ISOs, just makes the `tested` jobset not depend on them, so I don't think the costs would change much.

Also, I most likely would not get rid of some minimal ISO, though perhaps later-kernel variant atop stable could be fine... but the price is about the same for unstable and stable, as we merge security fixes to stable on a daily basis, and unstable feels more suitable for this variant. (These get useful when your HW isn't well supported in our current default kernel.)  And we did not have issues with minimal ISOs AFAIK.

The boot tests seem to use a modified minimal ISO; some of the tests are slightly flakey IIRC.  I _suspect_ these modified ISOs might even not make it into cache.nixos.org due to not being a runtime reference in any (final) build product &ndash; but again, this PR as-is does not stop the tests from running, only from their success blocking the channel.
