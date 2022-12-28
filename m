From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] androidenv: fix missing packages in repo json
Date: Wed, 28 Dec 2022 20:54:26 +0000
Message-ID: <208137.rc1058583828@nixpkgs.nixlore.dev>
In-Reply-To: <208137.rc1058578695@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev> <208137.rc1058578695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137#discussion_r1058583828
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

Not really! Apparently `sdkmanager` strips "mips-android-sysimage-license's text\n" to "mips-android-sysimage-license's text", then make a hash. For the rest of licenses, they don't have "\n" in the end, so the previous code actually works for them. I don't want the `nil`! So `strip` is correct. Check

- https://ruby-doc.org/3.2.0/String.html#method-i-strip
- [https://www.ruby-docs.org/v/3.1.2/String/instance_method-strip!](https://www.ruby-docs.org/v/3.1.2/String/instance_method-strip!)
