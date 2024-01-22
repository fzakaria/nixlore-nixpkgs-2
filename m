From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Mon, 22 Jan 2024 07:45:28 +0000
Message-ID: <199705.rc1461454691@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1461138361@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1461138361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1461454691
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -8,6 +8,11 @@ In addition to numerous new and upgraded packages, this release has the followin
> 
> +- Users now default to a primary group named the same as the user, and with group id same as user id.
> +  Before it was "users" with group id 100 for normal users and "" (empty) for system users -- which meant system users required explicitly setting the primary group.
> +  This change gives better control over permissions/file sharing and aligns NixOS with other distros like Arch Linux/Debian/Fedora/Ubuntu.
> +  The new functionality is gated behind an option called `users.solitaryByDefault`, which defaults to true for `system.stateVersion >= 24.05`.

Yes, good point. (Although the breakage does seem "soft" to me -- all my $HOME files will still be accessible even without "users" membership.)

Should we bump the stateVersion in this PR one more release into the future (24.11)?

Or any other ideas?

(I was considering keeping it entirely opt-in for now, but I think we should have a plan to have solitaryByDefault = true _eventually_.)

There's also https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574 -- would posting there be enough?
