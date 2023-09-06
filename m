From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npmHooks: use adjacent packages, not buildPackages
Date: Wed, 06 Sep 2023 19:49:45 +0000
Message-ID: <253181.r1614101575@nixpkgs.nixlore.dev>
In-Reply-To: <253181@nixpkgs.nixlore.dev>
References: <253181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253181#pullrequestreview-1614101575
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good to me! And should fix some cross issues I noticed, but hadn't had time to deal with

It actually looks like this will also fix another bug I've been meaning to get to (specifically that the `nodeGyp` version used in the config hook might differ from the `nodejs` version when overriding, since it fishes it out of `buildPackages` and so would need both `npmHooks` and `buildPackages` overridden when the `nodeGyp` entrypoint from latest `nodejs` is incompatible with the overriden `nodejs` version (which happens occasionally))

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
