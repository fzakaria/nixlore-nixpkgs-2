From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: inherit upstream's build flags
Date: Sun, 06 Feb 2022 13:38:44 +0000
Message-ID: <158270.rc800181425@nixpkgs.nixlore.dev>
In-Reply-To: <158270.patch.1122130c6f5b@nixpkgs.nixlore.dev>
References: <158270@nixpkgs.nixlore.dev> <158270.patch.1122130c6f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158270#discussion_r800181425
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

Just a quick heads-up: Using strings looks like a bad idea. This was an attribute set and it should remain one (e.g., important for overriding).
