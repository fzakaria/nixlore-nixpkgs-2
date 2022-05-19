From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: Fix CLI clamav programs not finding configuration files
Date: Thu, 19 May 2022 13:46:16 +0000
Message-ID: <173619.c1131713762@nixpkgs.nixlore.dev>
In-Reply-To: <173619@nixpkgs.nixlore.dev>
References: <173619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173619#issuecomment-1131713762
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the breakage and thanks for the fix! I missed out the bit where I should have tested 0.105 because of confusion with the other version bump...

clamd has `PrivateTmp` set to true, so it doesn't have the same view of the filesystem as the outside. This is probably why clamdscan fails as you describe, and ought to have been the case before the update as well AFAIU.
