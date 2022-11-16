From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Wed, 16 Nov 2022 15:00:08 +0000
Message-ID: <194310.c1317158016@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1317158016
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those are all actions we need to check once in a while which makes more work. And the hardest part is remember doing that and I can guarantee you that it will be slowly forgotten in a while. I personally have zero trust in upstreams to properly update dependencies.

Do you want me to put a check for it in the update script so that r-ryantm can handle it? I don't think I can set `meta.insecure` and have r-ryantm still PR it (since it would break eval), but I can have it put a comment for the reviewer to mark it insecure. I truly get your concern and I don't *want* to have to have something be done manually or as it is remembered, but I'm having trouble understanding what you are suggesting I do about it then

> If a package needs a dependency with custom patches then we can either use the vendored one or apply the patch on top of our package.

Applying the patches to our own versions would require even more custom and fragile makefile parsing against upstream and would require manual intervention for each update, but I suppose it can be done -- the problems below still would matter though

> There is no technically reason to not use our libraries, or is there other than it could fail with later updates? That would apply to probably every other package, too, so that is acceptable.

Yes there are several technical reasons, I'll condense everything brought up in reviews and comments above into a numbered list here:

1. The upstream build system builds these libraries statically from source (like how Rust or Golang do via locked dependency versions, even if this can be less than ideal)
2. We could override versions with a bit of creativity to match the versions in nixpkgs, however given the upstream build system applies some patches to e.g. boringssl, this would require manual intervention a lot of/most of the time during updates and would still have problem 5 below
    - This is the most doable thing if problem 5 is not a concern, but if we do not solve problem 5 I'll only have limited capacity to perform intensive updates when it inevitably breaks and I may not be able to get to it (since this is just a leaf package that nothing else depends on -- more critical libraries I'd dedicate a lot more time to)
3. We cannot just use the dependencies from nixpkgs directly without redoing upstream's build system to accept linking against pre-built .so's for these libraries and would require specialized and overridden versions of those packages to make sure all of the relevant stuff is turned on or off in the dependencies meson/autotools configuration
    - Without solving this, you will get zero benefit from nix-specific patches to these dependencies in nixpkgs since they will be unused and only source version numbers would be changed
4. Making all of the above less difficult would require significant patches to the build system that diverge from upstream, which they are unlikely to accept given it goes against the determinism that project seeks to achieve
    - I do *not* like maintaining patches that significantly diverge from upstream in nixpkgs
5. The tests are highly likely to start failing if some dependencies like NSS and boringssl don't match version exactly
    - The whole point of the project is to have exact TLS fingerprints (and exact HTTP request header fingerprints), but updates to TLS libraries will cause different TLS extensions and whatnot to be used as they are added and enabled by default and would break the fingerprints that the tests check

---

@SuperSandro2000, I really do understand your concerns, but I do not know of a way or am not skilled enough to address these in a way that doesn't make this package unmaintainable immediately after being merged

If that just means this does not get merged into nixpkgs and we stick with a prebuilt binary that has similar problems instead (but not tests), then so be it I suppose since your concerns are valid and I don't know what we can do about them

Also, I do not want this response to come off as antagonistic, as I do genuinely appreciate all of your reviews and insights on my PRs, so I apologize if it does come off that way. There just seems to be critical miscommunications about what the issue here is. Thank you again for reviewing and continuing to discuss this stuff ❤️
