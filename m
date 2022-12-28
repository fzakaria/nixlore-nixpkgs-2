From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] androidenv: fix missing packages in repo json
Date: Wed, 28 Dec 2022 21:10:13 +0000
Message-ID: <208137.rc1058592347@nixpkgs.nixlore.dev>
In-Reply-To: <208137.rc1058578695@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev> <208137.rc1058578695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137#discussion_r1058592347
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
> @@ -154,7 +154,7 @@ def normalize_license license
>    license = license.dup
>    license.gsub!(/([^\n])\n([^\n])/m, '\1 \2')
>    license.gsub!(/ +/, ' ')
> -  license
> +  license.strip

I try to understand your point by running it in IRB, but without success! would you elaborate on the corner case that would go wrong with `strip`? and how `strip!` would solve it? Thanks!
