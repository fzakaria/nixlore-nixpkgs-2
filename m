From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Sun, 13 Mar 2022 22:45:49 +0000
Message-ID: <162436.rc825515079@nixpkgs.nixlore.dev>
In-Reply-To: <162436.rc825434872@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.rc825434872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r825515079
X-GitHub-Login: steinybot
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

I looked pretty hard but that doesn't mean that it doesn't exist. I'm guessing it might have something to do with the builds having to run on apple hardware so being on a separate build pool. I tried guessing various URLs with no success. I also tried searching GitHub and Google to see if it had been indexed.

Homebrew hasn't solved it either: https://github.com/Homebrew/homebrew-cask/blob/HEAD/Casks/google-chrome.rb
