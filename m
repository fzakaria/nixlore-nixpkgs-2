From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 31 Jan 2022 08:37:24 +0000
Message-ID: <157329.rc795437902@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.b5b3ee4f7884@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.b5b3ee4f7884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r795437902
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -338,6 +349,11 @@ in rec {
>          configuration switch if its definition has changed.  If
>          enabled, the value of <option>restartIfChanged</option> is
>          ignored.
> +
> +        This option should not be used anymore in favor of
> +        <option>reloadTriggers</option> which allows more granular
> +        control of when a service is reloaded and when a service
> +        is restarted.

We seem to be only having 2 instances of this in nixpkgs. I'd rather see this removed, and migration guides be shown in the release notes.
