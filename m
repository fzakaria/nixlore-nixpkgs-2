From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Wed, 23 Mar 2022 21:49:18 +0000
Message-ID: <162436.rc833750911@nixpkgs.nixlore.dev>
In-Reply-To: <162436.rc825436499@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.rc825436499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r833750911
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
> @@ -1,5 +1,7 @@
>  {
>    "stable": {
> +    "version_darwin": "99.0.4844.51",
> +    "sha256_darwin": "14v5r6qn34k7jw2qilay4b3495gcjq701714732q23zn17jfynv6",

> Are you suggesting to have a separate update script too?

Not sure, depends on the final implementation (if lots of changes are required or if we can re-use most of the code).

> It seems like it should be possible to do with GitHub actions.

Yes. I actually have this on my TODO list for a while but never got around to it as it lacks priority (I doubt it would help that much and a lot of boring code would probably have to be written for the testing, to avoid duplicate PRs, etc.).

> Isn't this a general problem? I'm surprised nixpkgs doesn't have a solution to this already.

We have a bot that can update some packages if the build still succeeds but we don't have a good and generalized solution yet (the problem are some details / exotic packages / etc.).

> Whoever runs the update will be updating both Darwin and Linux at the same time (that's what I have been doing and since you have already updated Linux then those are left as-is).

That would be ideal. Unfortunately the Darwin channel doesn't always match the Linux channel though (but it might not be that bad - I only noticed some extra updates to the Darwin channel so far).

> I think this makes the most sense as the versions will be in sync across each platform.

There's no need for `version_darwin` if that would be the case.

Anyway, just some quick notes, we should figure out the impurity issues first.
