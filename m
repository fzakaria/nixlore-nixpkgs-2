From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Wed, 23 Mar 2022 07:11:33 +0000
Message-ID: <162436.rc832918383@nixpkgs.nixlore.dev>
In-Reply-To: <162436.rc825436499@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.rc825436499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r832918383
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
> @@ -1,5 +1,7 @@
>  {
>    "stable": {
> +    "version_darwin": "99.0.4844.51",
> +    "sha256_darwin": "14v5r6qn34k7jw2qilay4b3495gcjq701714732q23zn17jfynv6",

If we have a single update script (as there is with the current state) then there aren't going to be any conflicts once this is merged. Whoever runs the update will be updating both Darwin and Linux at the same time (that's what I have been doing and since you have already updated Linux then those are left as-is). I think this makes the most sense as the versions will be in sync across each platform.

I don't like the `_darwin` suffix either but I did it that way to be consistent with how it is for `chromedriver`.

In saying that, I do think the `darwin-sources.json` format is a bit weird. I'm assuming we have to keep it how it is since it is used from other packages (or perhaps change this file format but still expose the same structure from the `upstream-info` attribute).

Here is how I did it for the JetBrains products https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/versions.json. I think that works quite nicely.
