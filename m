From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Sun, 23 Jan 2022 21:17:54 +0000
Message-ID: <156096.rc790332223@nixpkgs.nixlore.dev>
In-Reply-To: <156096.rc790302093@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.rc790302093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r790332223
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -123,7 +126,14 @@ assert withHomed -> withCryptsetup;
> [...]
> +  wantGcrypt = withResolved || withImportd;
> +  version = "250.3";
> +
> +  # Bump this variable on every (major) version change. See below (in the meson options list) for why.
> +  # command:
> +  #  $ curl -s https://api.github.com/repos/systemd/systemd/releases/latest | \
> +  #     jq '.created_at|strptime("%Y-%m-%dT%H:%M:%SZ")|mktime'
> +  releaseTimestamp = "1640290180";

It seems we can't, as we just fetch a git tag.  `SOURCE_DATE_EPOCH` is 315532800 (1980-01-01T00:00:00+00:00).
