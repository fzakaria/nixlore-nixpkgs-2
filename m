From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Wed, 16 Mar 2022 16:54:37 +0000
Message-ID: <163705.rc828243277@nixpkgs.nixlore.dev>
In-Reply-To: <163705.rc828067281@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev> <163705.rc828067281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#discussion_r828243277
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py
> @@ -66,8 +66,11 @@ def update_file(relpath, version, sha256, rev=None):
>      tdesktop_version = tdesktop_tag.lstrip('v')
>      tdesktop_hash = nix_prefetch_git('https://github.com/telegramdesktop/tdesktop.git', tdesktop_tag)
>      update_file('default.nix', tdesktop_version, tdesktop_hash)
> +    tdesktop_beta_tag = github_api_request('repos/telegramdesktop/tdesktop/releases')[0]['tag_name']

I disagree with it, this line give us both prereleases and stable releases, and for now(for version 3.6.0) we should take stable release to be updated on the last version
NB: if you download beta release from official telegram site, https://desktop.telegram.org/changelog#beta-version, however 3.5.6 version provided, it will autoupdate to 3.6.0
