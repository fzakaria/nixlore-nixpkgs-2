From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: inherit upstream's build flags
Date: Sun, 06 Feb 2022 15:28:11 +0000
Message-ID: <158270.rc800195251@nixpkgs.nixlore.dev>
In-Reply-To: <158270.rc800181425@nixpkgs.nixlore.dev>
References: <158270@nixpkgs.nixlore.dev> <158270.rc800181425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158270#discussion_r800195251
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -287,25 +287,9 @@ let
> [...]
> -      google_default_client_secret = "";
> -      safe_browsing_mode = 0;
> -      use_official_google_api_keys = false;
> -      use_unofficial_version_number = false;
> -    } // (extraAttrs.gnFlags or {}));
> +    })
> +    + " " + optionalString ungoogled (readFile "${ungoogler}/flags.gn")
> +    + " " + mkGnFlags (extraAttrs.gnFlags or {});

Yes, `importTOML` would be nice :)
Another thing that I've missed: We (AFAIK) cannot use `readFile "${ungoogler}/flags.gn"` (technically we can via IFD but it is basically forbidden since it will require building `ungoogler` for the evaluation of `ungoogled-chromium` - and it should be disabled on Hydra).

But we can still use that approach by simply putting `flags.gn` inside Nixpkgs (maybe `pkgs/applications/networking/browsers/chromium/ungoogled-flags.nix`?).
It'd be great if you could update `pkgs/applications/networking/browsers/chromium/update.py` accordingly (but I could also help you with that).
