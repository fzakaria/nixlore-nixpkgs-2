From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lemmy: remove option removed upstream
Date: Tue, 13 Jun 2023 20:00:25 +0000
Message-ID: <237471.rc1228636269@nixpkgs.nixlore.dev>
In-Reply-To: <237471.rc1228479763@nixpkgs.nixlore.dev>
References: <237471@nixpkgs.nixlore.dev> <237471.rc1228479763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237471#discussion_r1228636269
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -38,6 +38,8 @@
> 
>  - `fileSystems.<name>.autoResize` now uses `systemd-growfs` to resize the file system online in stage 2. This means that `f2fs` and `ext2` can no longer be auto resized, while `xfs` and `btrfs` now can be.
> 
> +- `services.lemmy.settings.federation` was removed in 0.17.0 and no longer has any effect. Enabling federation is now controlled by configuring the instance's hostname.

Good question actually, it made me realize my description was slightly wrong. I'll edit this into the commit too but so I don't forget:

* Relevant piece of the release notes is in here: https://github.com/LemmyNet/lemmy/blob/c32585b03429f0f76d1e4ff738786321a0a9df98/RELEASES.md#upgrade-instructions
* The hostname must be set AND federation must be enabled in the database (typically via the admin UI) in order for federation to function.
