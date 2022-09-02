From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: deprecate docbook option docs
Date: Fri, 02 Sep 2022 14:49:10 +0000
Message-ID: <189318.rc961764451@nixpkgs.nixlore.dev>
In-Reply-To: <189318.rc961502799@nixpkgs.nixlore.dev>
References: <189318@nixpkgs.nixlore.dev> <189318.rc961502799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189318#discussion_r961764451
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -179,6 +181,8 @@ Use `configure.packages` instead.
>  
>  - memtest86+ was updated from 5.00-coreboot-002 to 6.00-beta2. It is now the upstream version from https://www.memtest.org/, as coreboot's fork is no longer available.
>  
> +- Option descriptions, examples, and defaults writting in DocBook are now deprecated and will generate informational messages during the documentation build. Using CommonMark is preferred and will become the default in 23.05.

> anything that wants to support both can either go the trivial route with a let mdDoc = lib.mdDoc or lib.id; in prefix and using documentation that works with both renderers, or it can have two texts and switch between them based on pkgs.version

Both of those are far from ideal and require a lot of work. Third-party tools should also have a chance for a smooth transition with an appropriate deprecation period. Merging this PR as-is would require home-manager, nix-darwin (and anything else rendering docs using the module system) to effectively immediately update all their docbook to markdown, support for which was only introduced [a couple months ago](https://github.com/NixOS/nixpkgs/pull/176146).

This is how I think the deprecation strategy should look like:
- 22.11: Introduce support for markdown docs (https://github.com/NixOS/nixpkgs/pull/176146). Mention in the release notes that support for docbook will be deprecated in the next release and removed in the one after that. No warning for docbook yet. This allows third-party tools to read release notes and prepare for the next release, such that they won't cause any warnings for users.
- 23.05: Deprecate docbook support by adding a warning when `mdDoc` isn't used. The warning mentions that docbook support will be removed in the next released. This pushes everybody to use `mdDoc`, explicitly confirming that they have transitioned their code to markdown.
- 23.11: Remove docbook support either by using markdown implicitly for unannotated strings. This is only safe assuming everybody did the transition to 23.05, if somebody updates from older releases, they'd never get the warning to move to `mdDoc`, but considering the alternative of throwing an error for unannotated strings, that's a worthwhile tradeoff imo.
- (future): Slowly deprecate `mdDoc` with a warning, then an error, then a complete removal


So essentially there's two deprecation phases: An initial silent one for third-party tools to prepare a smooth NixOS/nixpkgs upgrade for their users, and a noisy one (warning) for end users. And if a third-party tool misses the first phase of deprecation, they will get complaints by their users during the second one.

Yes this means that we'll have to wait with the docbook removal for another year, but that's just how deprecation works with a stable API surface (which is expected of nixpkgs).
