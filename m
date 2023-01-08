From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: skip re-escaping literal expressions
Date: Sun, 08 Jan 2023 12:59:42 +0000
Message-ID: <209501.rc1064138946@nixpkgs.nixlore.dev>
In-Reply-To: <209501.patch.18df33f5bc99@nixpkgs.nixlore.dev>
References: <209501@nixpkgs.nixlore.dev> <209501.patch.18df33f5bc99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209501#discussion_r1064138946
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/generateDoc.py b/nixos/lib/make-options-doc/generateDoc.py
> @@ -49,14 +53,14 @@ def generate_commonmark(options):
>          if 'default' in value:
>              print('*_Default_*')
>              print('```')
> -            print(json.dumps(value['default'], ensure_ascii=False, separators=(',', ':')))
> +            print(json.dumps(value['default'], cls=OptionsEncoder, ensure_ascii=False, separators=(',', ':')))

This is still wrong. It shouldn't use a json encoder at all, but rather pretty print a Nix value.
