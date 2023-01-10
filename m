From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.6.2 -> 15.7.2
Date: Tue, 10 Jan 2023 12:46:07 +0000
Message-ID: <207127.rc1065743118@nixpkgs.nixlore.dev>
In-Reply-To: <207127.patch.8af85f7485f9@nixpkgs.nixlore.dev>
References: <207127@nixpkgs.nixlore.dev> <207127.patch.8af85f7485f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207127#discussion_r1065743118
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/update.py b/pkgs/applications/version-management/gitlab/update.py
> @@ -155,30 +138,26 @@ def update_rubyenv():
> [...]
>      subprocess.check_output(['bundix'], cwd=rubyenv_dir)
>  
> -    with open(rubyenv_dir / 'Gemfile', 'w') as f:
> -        for gem in VENDORED_GEMS:
> -            gemfile = gemfile.replace(f'path: \'vendor/gems/{gem}\'', f'path: \'{gem}\'')
> -
> -        f.write(gemfile)
> +    # Patch the gemset, but keep the original file so that bundix won't complain.

Bundix is run before this, though? I feel like it would be better to not have two copies of the gemset in-tree for no reason, unless I'm misunderstanding something.
