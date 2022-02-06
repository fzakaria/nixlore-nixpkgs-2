From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: inherit upstream's build flags
Date: Sun, 06 Feb 2022 18:31:26 +0000
Message-ID: <158270.rc800216999@nixpkgs.nixlore.dev>
In-Reply-To: <158270.rc800181425@nixpkgs.nixlore.dev>
References: <158270@nixpkgs.nixlore.dev> <158270.rc800181425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158270#discussion_r800216999
X-GitHub-Login: samuelgrf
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

Done!
It's been a long time since I've last written any Python, so I'd appreciate any feedback on the changes to `update.py`.
