From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noriskclient-launcher-unwrapped: 0.6.31 -> 0.6.32, disable self-update
Date: Sun, 13 Dec 2026 22:05:57 +0000
Message-ID: <601563.rc4906487478@nixpkgs.nixlore.dev>
In-Reply-To: <601563.rc4904273014@nixpkgs.nixlore.dev>
References: <601563@nixpkgs.nixlore.dev> <601563.rc4904273014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601563#discussion_r4906487478
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-self-update.patch b/pkgs/by-name/no/noriskclient-launcher-unwrapped/disable-self-update.patch
> @@ -0,0 +1,17 @@
> [...]
> +     is_beta_channel: bool,
> + ) -> AppResult<Option<UpdateCheckResult>> {
> ++    // Updates are managed by Nix
> ++    return Ok(None);
> ++
> +     let current_version = app_handle.package_info().version.to_string();
> +     let channel = if is_beta_channel { "Beta" } else { "Stable" };
> +

I only got to this comment now, and it was already merged. Sounds reasonable to offer the same as Flatpak, so users know if they are using an outdated launcher.

If you prefer that, I could open a PR with the change. Or if you prefer to do it yourself, feel free to ping me (or the gaming team) so we can help review and get it merged sooner.

I am not familiar with upstream, but if they are receptive to outside PRs, it may be even nicer to add a "managed by a package manager" option there, so the button could display something like "update through your package manager".
