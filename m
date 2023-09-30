From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.6.3 -> 2.6.4
Date: Sat, 30 Sep 2023 21:36:41 +0000
Message-ID: <258005.c1741864487@nixpkgs.nixlore.dev>
In-Reply-To: <258005@nixpkgs.nixlore.dev>
References: <258005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258005#issuecomment-1741864487
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see in the log:

```
No composer.lock file found, consider adding one to your repository to ensure reproducible builds.
```

That's a real issue. We need to fix this asap.

Issue identified... the `composer.lock` is stripped out of the Composer sources... see: https://github.com/composer/composer/blob/main/.gitattributes

Issue fix in upcoming PR  => #258005

I guess we can close this one.

All this time I've been working with this builder and I've never saw that before !
