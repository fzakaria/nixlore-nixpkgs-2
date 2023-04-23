From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ungoogled-chromium,chromium+llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com, fix various update script issues
Date: Sun, 23 Apr 2023 21:06:45 +0000
Message-ID: <225281.rc1174652471@nixpkgs.nixlore.dev>
In-Reply-To: <225281.rc1172974193@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev> <225281.rc1172974193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281#discussion_r1174652471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -90,28 +90,32 @@ def get_channel_dependencies(version):
> [...]
>  
>  
> -def get_latest_ungoogled_chromium_tag():
> -    """Returns the latest ungoogled-chromium tag using the GitHub API."""
> -    api_tag_url = 'https://api.github.com/repos/Eloston/ungoogled-chromium/tags?per_page=1'
> +def get_latest_ungoogled_chromium_tag(linux_stable_versions):
> +    """Returns the latest ungoogled-chromium tag for linux using the GitHub API."""
> +    api_tag_url = 'https://api.github.com/repos/ungoogled-software/ungoogled-chromium/tags'

The rate limiting is per IP for the entire API. If you are in a shared space then the rate limiting is often very quickly hit.
