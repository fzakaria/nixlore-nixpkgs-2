From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: add option to enable sending mail
Date: Sat, 15 Aug 2026 05:22:51 +0000
Message-ID: <157364.r4942949490@nixpkgs.nixlore.dev>
In-Reply-To: <157364@nixpkgs.nixlore.dev>
References: <157364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157364#pullrequestreview-4942949490
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, and sorry for having to wait for so long.

I left some feedback, but I think the required sandboxing changes are specific to the MTA being used, since when using a recent postfix version (via sendmail, but I think mail uses it under the hood?) I had to add `CapabilityBoundingSet = [ "CAP_DAC_OVERRIDE" ]` to make it work.

I think it would be nice if some tests are added to ensure that the most important MTAs work with the remaining sandboxing, but if that is too much for you I can look into that.
