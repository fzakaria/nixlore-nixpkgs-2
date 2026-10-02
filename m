From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `callPackage` priority inversion
Date: Fri, 02 Oct 2026 05:00:58 +0000
Message-ID: <216083.c5945893518@nixpkgs.nixlore.dev>
In-Reply-To: <216083@nixpkgs.nixlore.dev>
References: <216083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216083#issuecomment-5945893518
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Obviously at this point the default can't be changed

Honestly, I'm not entirely sure this is the case. The current behavior is already prone to breaking changes (for example, if a package has an argument like `useMupdf ? true` and at some point there's a new package called `useMupdf`, then the original package will be broken.

This will almost certainly be caught in the PR by something like nixpkgs-review, but if we're at the point of manual intervention, it won't be hard to do manual intervention when fixing this behavior either. The issue in this regard is the breaking change for consumers of `lib.customization`.

The only benefit I can see from the current behavior is to work like Gentoo's USE flag, where one can use a nixpkgs overlay to set various default options on how the system should behave. I suspect there aren't many people making use of this, and I'd argue the correct place for that is in the nixpkgs config.
