From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Sat, 08 Jan 2022 20:32:14 +0000
Message-ID: <150837.c1008142315@nixpkgs.nixlore.dev>
In-Reply-To: <150837@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#issuecomment-1008142315
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I didn't see this one -- my patchset was done before #144761, but was used in our production privately. Thanks for the heads up!

After a brief comparison, I see these differences:

1. I moved `google-compute-engine-oslogin` to `google-guest-oslogin`, but I don't see any reason to do this now -- it just seems plain wrong. I'll investigate;
2. #144761 disables OS Login in `google-guest-agent`. I didn't see any issues with it back when implementing my patchset, though it was more than half a year ago and I might have missed something. OS Login seems to work now but I'll re-check in case any error messages appear;
3. I use upstream systemd units and as little extra configuration as possible. OTOH #144761 might have some interesting configuration options that I missed. Need to compare.

Overall both PRs do the same thing, so I'm okay with closing this one and helping with #144761. First we need to investigate why does my PR work correctly with OS Login (or at least used to work). I also see some interesting comments re:ZFS there.
