From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/make-options-doc: skip re-escaping literal expressions
Date: Sun, 08 Jan 2023 14:25:56 +0000
Message-ID: <209501.rc1064151924@nixpkgs.nixlore.dev>
In-Reply-To: <209501.rc1064138946@nixpkgs.nixlore.dev>
References: <209501@nixpkgs.nixlore.dev> <209501.rc1064138946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209501#discussion_r1064151924
X-GitHub-Login: sandydoo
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

Ah, cool! I was worried there could be arbitrary JSON in there, given all these json dumps, but looks like we don't need any of that.
