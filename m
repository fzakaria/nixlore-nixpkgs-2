From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginkgo: fix test falures
Date: Wed, 13 Apr 2022 14:46:43 +0000
Message-ID: <168493.c1098143235@nixpkgs.nixlore.dev>
In-Reply-To: <168493@nixpkgs.nixlore.dev>
References: <168493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168493#issuecomment-1098143235
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ###### Description of changes
>
> Changes in #161985 broke ginkgo's tests since it doesn't respect excludedPackages in checks anymore
>
> Why did #161985 not put `grep -q "$exclude" <<<$pkg && continue` within the `buildGoDir` function to retain the previous behavior?

The reason I started in on #161985 was because the exclusion *was* happening in `buildGoDir` and there were confusing messages of "Building package" of a package that should have been excluded. #167912 puts the filtering into `getGoDirs` were it should have been always imo.
