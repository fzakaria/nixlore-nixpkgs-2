From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libutil.a when libutil.so.1 is unavailable
Date: Sun, 24 Sep 2023 13:45:38 +0000
Message-ID: <254334.rc1335180210@nixpkgs.nixlore.dev>
In-Reply-To: <254334.patch.9ced81cfbd5c@nixpkgs.nixlore.dev>
References: <254334@nixpkgs.nixlore.dev> <254334.patch.9ced81cfbd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254334#discussion_r1335180210
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -154,6 +154,8 @@ in
>        mkdir -p $static/lib
>        mv $out/lib/*.a $static/lib
>        mv $static/lib/lib*_nonshared.a $out/lib
> +      # If libutil.so.1 is missing, libutil.a is required.
> +      test -f $out/lib/libutil.so.1 || mv $static/lib/libutil.a $out/lib

Can you elaborate why it's needed in `$out` rather than `$static`?
