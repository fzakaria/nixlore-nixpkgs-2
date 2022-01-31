From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 31 Jan 2022 09:18:18 +0000
Message-ID: <157329.rc795469794@nixpkgs.nixlore.dev>
In-Reply-To: <157329.rc795437902@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.rc795437902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r795469794
X-GitHub-Login: dasJ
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

I'd go for fixing the instances and hiding this option for the 22.05 release instead of removing it.
This way we get around the annoying case where people who are using `reloadIfChanged` have to migrate it while migrating to 22.05 because the new option doesn't exist in 21.11 and the old one doesn't exist on 22.05.
When hiding the option and removing it for 22.11, people have the full 22.05 release to migrate.

**Edit**: There are currently 21 uses of the flag, not just 2. I'd go with hiding the old option and pinging maintainers on a tracking issue after this PR is merged
