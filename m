From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Wed, 23 Mar 2022 21:40:10 +0000
Message-ID: <162436.rc833745385@nixpkgs.nixlore.dev>
In-Reply-To: <162436.rc825434872@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.rc825434872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r833745385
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

Ok, thanks for checking :) Unfortunately this could be a blocker as Nixpkgs channels can be quite delayed and this could cause more problems than it's worth. I haven't checked that part of the implementation yet but I assume that it uses the usual URL + checksum approach and that the usual problems apply. The main problem is that the content of the URL wont always match the checksum (Nixpkgs/NixOS channel too old, etc.) and the build will fail as a result (even caching by Hydra doesn't fully solve this issue and proprietary packages like Google Chrome shouldn't be cached anyway - I'm not sure though if that's implemented correctly).

Anyway, I'm not sure how to move forward with this. It would be best if you could find additional reviewers as this is beyond my knowledge of Nixpkgs policies, etc. Personally, I'm unfortunately against this (unless I missed something and we can avoid those impurity issues) but I'm fine with it if another committer approves it.
