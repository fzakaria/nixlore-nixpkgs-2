From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Sun, 16 Apr 2023 07:24:12 +0000
Message-ID: <169116.rc1167751721@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1163342768@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1163342768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1167751721
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -3181,6 +3181,29 @@ let
> [...]
> +        before = ["shutdown.target" "initrd-switch-root.target"];
> +        conflicts = ["shutdown.target" "initrd-switch-root.target"];
> +        unitConfig.DefaultDependencies = false;
> +        serviceConfig = {
> +          # This service does nothing when starting, but brings down
> +          # interfaces when switching root. This is the easiest way to
> +          # ensure proper ordering while stopping
> +          Type = "oneshot";

> Sorry, i still dont understand why it's desirable to flush, and why this is on by default.

@flokli Well, for one thing, this PR changes it so it *isn't* on by default if systemd initrd is enabled. And whether or not the desire to flush makes sense is sort of immaterial to this PR, no? The option has existed in the scripted initrd for a long time. This PR merely implements the feature, and disables it by default with systemd initrd because you're right, it doesn't really make a whole lot of sense most of the time I don't think
