From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Sat, 01 Oct 2022 09:41:24 +0000
Message-ID: <191369.rc985078134@nixpkgs.nixlore.dev>
In-Reply-To: <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r985078134
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
> @@ -0,0 +1,47 @@
> [...]
> +
> +    if not url:
> +        url=subprocess.check_output(
> +            ["nix-instantiate", "--eval", "-E",
> +             f"with import ./. {{}}; dirOf (lib.head {attr_path}.src.urls)",
> +             ],
> +            text=True,
> +        ).strip('"\n')

Not sure if Nix might not escape some special character when printing. Would recommend passing `--json` to `nix-instantiate` and then using `json.loads` instead of stripping `"`.
