From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Tue, 06 Oct 2020 08:41:00 +0000
Message-ID: <93450.rc500104599@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.3248506a002a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500104599
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -6,37 +6,97 @@ let
> [...]
> +  optionYesNo = option: if option then "yes" else "no";
> +  # configuration on media directory
> +  mediaDirectory = {
> +    options = {
> +      path = mkOption {
> +        type = types.str;
> +        description = ''
> +          Absolute directory path to the media directory to index

All the descriptions should add with a period. Unfortunately I didn't find any formal docs to reference here, but it seems to be the de-facto standard (looking at `man configuration.nix`).
