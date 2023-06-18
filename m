From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Sun, 18 Jun 2023 14:01:17 +0000
Message-ID: <238331.r1485078058@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#pullrequestreview-1485078058
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Excellent!

* With 5d8e668d16f7ce7c32399007d3a49a27322ac3ed, the issue described in #237427 should disappear and we'd be able to revert #237512 for good (and live worriless when the functions are finally removed after a deprecation period of one or two releases, I guess).
* We should add polyfills to 23.11, so backporting cross changes becomes easier. These would have the form: `canExecute = machinePlatform: machinePlatform.canExecute` etc. This wouldn't break anything, but would ideally make backported changes just work (as long as they apply)

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
