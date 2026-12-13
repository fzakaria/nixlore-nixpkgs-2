From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noriskclient-launcher-unwrapped: 0.6.31 -> 0.6.32, disable self-update
Date: Sun, 13 Dec 2026 13:21:52 +0000
Message-ID: <601563.rc4904273014@nixpkgs.nixlore.dev>
In-Reply-To: <601563.patch.9e7f2c4faf80@nixpkgs.nixlore.dev>
References: <601563@nixpkgs.nixlore.dev> <601563.patch.9e7f2c4faf80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601563#discussion_r4904273014
X-GitHub-Login: Hythera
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

Upstream even offers users to manually update the launcher when installed through Flatpak (clicking the update button doesn't work there either). Less obstructive would be to only return `None` in the `update_channel` function. That would skip auto updating but still show the update button when a new version is available. But IMO this is also fine. 
Upstream issue: https://norisk.gg/issues/1114
