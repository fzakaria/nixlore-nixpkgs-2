From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Sun, 13 Mar 2022 11:53:44 +0000
Message-ID: <162436.rc825436499@nixpkgs.nixlore.dev>
In-Reply-To: <162436.patch.ee3962e34b9e@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.patch.ee3962e34b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r825436499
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

That structure is a blocker for me.
1) It will cause merge conflicts (Git doesn't know enough about the structure by default)
2) It should at least have a structure like `stable.{linux,darwin}.*` (vs. the `_darwin` suffix). and for Chrome we currently use `sha256bin64`.

Actually I think it'd be best to add a completely new file (maybe something like `darwin-sources.json`) for Darwin. It might be useful to re-use the update script but we should avoid too much Darwin-specific complexity (currently it requires some major changes and additional dependencies - and the script is already more complex than it should be).

Also: Will you be up to maintain the macOS versions (i.e., subscribing to release notifications (e.g., via the RSS feed) and updating within days)? Because I won't have time/motivation for it and updates are security critical (therefore you also have to decide if you want to maintain all three channels or just the stable channel). - That's actually the most important question for now.
