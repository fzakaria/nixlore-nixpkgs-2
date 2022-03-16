From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `tdesktop-beta`: init at 3.6.0 & `tdesktop`: fix executable path for shortcuts
Date: Wed, 16 Mar 2022 14:21:50 +0000
Message-ID: <163705.rc828067701@nixpkgs.nixlore.dev>
In-Reply-To: <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
References: <163705@nixpkgs.nixlore.dev> <163705.patch.7479e7e87741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163705#discussion_r828067701
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py
> @@ -55,7 +55,7 @@ def update_file(relpath, version, sha256, rev=None):
>          for line in f:
>              result = line
>              result = re.sub(r'^  version = ".+";', f'  version = "{version}";', result)
> -            result = re.sub(r'^    sha256 = ".+";', f'    sha256 = "{sha256}";', result)
> +            result = re.sub(r'^(\s*)sha256 = ".+";', f'\g<1>sha256 = "{sha256}";', result)

```suggestion
            result = re.sub(r'^(\s*)sha256 = ".+";', fr'\g<1>sha256 = "{sha256}";', result)
```
