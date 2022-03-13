From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Sun, 13 Mar 2022 11:39:59 +0000
Message-ID: <162436.rc825434872@nixpkgs.nixlore.dev>
In-Reply-To: <162436.patch.f03fed189f40@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.patch.f03fed189f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r825434872
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -105,10 +118,35 @@ def get_latest_ungoogled_chromium_build():
> [...]
> +
> +def get_latest_chrome_mac_hash(channel_name, version):
> +    """Returns the SHA256 hash of the latest macOS build for Chrome."""
> +    url = chrome_mac_url(channel_name)
> +    hash, path = nix_prefetch_url(url, path=True)
> +    # The macOS download doesn't have a known version specific URL
> +    # so download the latest and check that the version is what is
> +    # expected.

Oops, that is far from ideal... :o
How well did you check that? And did you look at what Homebrew, etc. are doing (if they have a Chrome package)?

Edit: From a quick look it unfortunately doesn't look good. Old Chromium builds are available but I haven't found links for Chrome Builds yet:
- https://www.chromium.org/getting-involved/download-chromium/
- Unofficial: https://chromium.cypress.io/
