From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pull_request_template: Add release note criteria
Date: Fri, 04 Jun 2021 12:46:54 +0000
Message-ID: <125421.rc645542028@nixpkgs.nixlore.dev>
In-Reply-To: <125421.rc645512017@nixpkgs.nixlore.dev>
References: <125421@nixpkgs.nixlore.dev> <125421.rc645512017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125421#discussion_r645542028
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
> @@ -59,6 +59,16 @@ Follow these steps to backport a change into a release branch in compliance with
> [...]
> +
> +Documentation in nixpkgs is transitioning to a markdown-centric workflow. Release notes now require a translation step to convert from markdown to a compatible docbook document.
> +
> +Steps for updating 21.11 Release notes:
> +
> +1. Edit `nixos/doc/manual/release-notes/rl-2111.section.md` with the desired changes
> +2. Run `./nixos/doc/manual/md-to-db.sh` to render `nixos/doc/manual/from_md/release-notes/rl-2111.section.xml`
> +3. Include changes to `rl-2111.section.md` and `rl-2111.section.xml` in the same commit.

It is necessary to keep pandoc and GHC out of the build closure of NixOS. This is only a temporary measure until we eradicate Docbook.
