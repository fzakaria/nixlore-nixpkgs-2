From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb attribute should refer to a newer version
Date: Sat, 07 May 2022 22:08:25 +0000
Message-ID: <155121.c1120304376@nixpkgs.nixlore.dev>
In-Reply-To: <155121@nixpkgs.nixlore.dev>
References: <155121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1120304376
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve never used MongoDB in production, but the [documentation](https://www.mongodb.com/docs/manual/release-notes/5.0-upgrade-standalone/) suggests that a 3.4 user cannot upgrade directly to 5.0 and must instead successively upgrade to 3.6, 4.0, 4.2, 4.4, and then 5.0, running `setFeatureCompatibilityVersion` at each step. Therefore, we’ll need a sufficiently long transition window in which all of those intermediate releases are buildable before we can start removing the old ones.
