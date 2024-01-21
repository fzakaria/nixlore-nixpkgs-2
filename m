From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sun, 21 Jan 2024 21:25:49 +0000
Message-ID: <199705.rc1461138361@nixpkgs.nixlore.dev>
In-Reply-To: <199705.patch.88d592952b23@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.patch.88d592952b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1461138361
X-GitHub-Login: ElvishJerricco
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

So, for any user that created their system using unstable *after* the branch-off of 23.11, won't this break things? Such users will have `stateVersion = "24.05";` but their files will all be owned by `me:users`.
