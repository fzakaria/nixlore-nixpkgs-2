From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_12: remove
Date: Thu, 12 Aug 2021 08:20:13 +0000
Message-ID: <133587.r728312140@nixpkgs.nixlore.dev>
In-Reply-To: <133587@nixpkgs.nixlore.dev>
References: <133587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133587#pullrequestreview-728312140
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have a bit of a headache with backporting a "silent downgrade" (because of `linuxPackages_latest_hardened`), but as you correctly pointed out, we don't really have another choice. Also, it seems as if there's only a single maintainer of these patches, so people who use this should be aware of the risk.

However I think that we should drop the `linuxPackages_latest_hardened`-attribute (on master only) entirely. Then we won't have situations like this in the future where the `_latest` attribute has to point to an older kernel version (which isn't intuitive).

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
