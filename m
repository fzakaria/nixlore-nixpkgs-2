From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: "no squash merges"
Date: Wed, 07 Dec 2022 00:54:32 +0000
Message-ID: <196153.rc1041638239@nixpkgs.nixlore.dev>
In-Reply-To: <196153.patch.714f94398434@nixpkgs.nixlore.dev>
References: <196153@nixpkgs.nixlore.dev> <196153.patch.714f94398434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196153#discussion_r1041638239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -53,6 +53,10 @@ In addition to writing properly formatted commit messages, it's important to inc
>  
>  For package version upgrades and such a one-line commit message is usually sufficient.
>  
> +We prefer not to use the "squash merge" feature in nixpkgs: in order to keep as much information as possible in the commit history, we expect pull requests to consist of self-contained commits as described above.

What do you mean by ``to keep as much information as possible in the commit history``? The improved [squash merge by Refined GitHub](https://github.com/refined-github/refined-github/wiki/Extended-feature-descriptions#clear-pr-merge-commit-message) for example pastes all the commit titles into the squash merge body. The body would be lost but PRs that have well written commit messages are usually not squash merged.

Also we do not expect commits to be fully self contained. It is totally fine to also update meta.homepage, cleanup up an old ToDos or improve formatting in an update commit. Also nodePackages and vimPlugins do auto commits for many packages at once by design and are not really self-contained.


Edit:

If this refers to the linked PR in the description then I have two additional comments:
- git shas are brittle and change when rebasing. IMO we do not need to put in extra effort to keep the hashes in PRs. The HEAD branch should not never be rebased but thats mainly because it would break branches of all contributors and could require massive amount of work to fixup.
- Keeping GPG signatures intakt is a good effort but if review suggestions are accepted then commits will never be marked with a valid signature in the web ui if vigilant mode is on. Also lately I often needed to turn off gpg signing because the gpg agent fell apart when switching my system.
