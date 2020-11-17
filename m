From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Tue, 17 Nov 2020 02:57:31 +0000
Message-ID: <101635.rc524853013@nixpkgs.nixlore.dev>
In-Reply-To: <101635.rc517231092@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev> <101635.rc517231092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635#discussion_r524853013
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2032,6 +2032,7 @@ in {
>    feedgenerator = callPackage ../development/python-modules/feedgenerator { inherit (pkgs) glibcLocales; };
>  
>    feedparser = callPackage ../development/python-modules/feedparser { };
> +  feedparser5 = callPackage ../development/python-modules/feedparser/5.x.nix { };  # For Python 2.x compatibility.

I looked into doing that, but there are other reasons to split off feedparser5 separately. For example, octoprint right now is Py3k compatible but their setup.py requires feedparser<6.

We could likely patch octoprint in place, I suspect that this <6 requirement is just there for safety against incompatible version bumps. I don't feel strongly either way. WDYT?
