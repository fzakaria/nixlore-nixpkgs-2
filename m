From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Tue, 01 Feb 2022 02:27:18 +0000
Message-ID: <157213.rc796223781@nixpkgs.nixlore.dev>
In-Reply-To: <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev> <157213.patch.c1d2042219f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#discussion_r796223781
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -130,15 +310,19 @@ in {
> [...]
> -        are encoded as strings as shown in the example.
> +
> +        YAML functions like <link xlink:href="https://www.home-assistant.io/docs/configuration/secrets/">secrets</link>
> +        can be passed as a string and will be unquoted automatically.
> +
> +        Unless this option is explicitly set to <literal>null</literal>
> +        we assume your <filename>configuration.yaml</filename> is
> +        managed through this module and thereby overwritten on startup.

I don't particularly like this change, but this is what RFC42 and default values ultimately means.
