From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Wed, 16 Mar 2022 14:21:27 +0000
Message-ID: <163705.rc828067281@nixpkgs.nixlore.dev>
In-Reply-To: <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev> <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#discussion_r828067281
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py
> @@ -66,8 +66,11 @@ def update_file(relpath, version, sha256, rev=None):
>      tdesktop_version = tdesktop_tag.lstrip('v')
>      tdesktop_hash = nix_prefetch_git('https://github.com/telegramdesktop/tdesktop.git', tdesktop_tag)
>      update_file('default.nix', tdesktop_version, tdesktop_hash)
> +    tdesktop_beta_tag = github_api_request('repos/telegramdesktop/tdesktop/releases')[0]['tag_name']

You'll get not the latest beta but the latest release tag here. This line is equal to `tdesktop_beta_tag = github_api_request('repos/telegramdesktop/tdesktop/releases/latest')['tag_name']`. You should get the latest release for which `prerelease` is `true`. Check [list-releases docs](https://docs.github.com/en/rest/reference/releases#list-releases--code-samples) for more info
