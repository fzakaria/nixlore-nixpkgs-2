From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meld: 3.21.2 -> 3.22.0
Date: Sun, 11 Sep 2022 14:12:38 +0000
Message-ID: <190598.rc967835652@nixpkgs.nixlore.dev>
In-Reply-To: <190598.rc967571674@nixpkgs.nixlore.dev>
References: <190598@nixpkgs.nixlore.dev> <190598.rc967571674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190598#discussion_r967835652
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/meld/fix-path.patch b/pkgs/applications/version-management/meld/fix-path.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/bin/meson.build
> ++++ b/bin/meson.build
> +@@ -2,6 +2,6 @@
> + configure_file(
> +     input: 'meld',
> +     output: 'meld',
> +-    command: ['../meson_shebang_normalisation.py', '@INPUT@', '@OUTPUT@'],
> ++    command: [python3, join_paths(meson.current_source_dir(), '../meson_shebang_normalisation.py'), '@INPUT@', '@OUTPUT@'],

Shall I match that one, or just keep it in my local overlay until your PR is ready?
