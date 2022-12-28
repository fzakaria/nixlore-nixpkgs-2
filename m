From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] androidenv: fix missing packages in repo json
Date: Wed, 28 Dec 2022 20:35:55 +0000
Message-ID: <208137.rc1058575750@nixpkgs.nixlore.dev>
In-Reply-To: <208137.rc1058557502@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev> <208137.rc1058557502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137#discussion_r1058575750
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/mkrepo.rb b/pkgs/development/mobile/androidenv/mkrepo.rb
> @@ -281,8 +281,18 @@ def parse_addon_xml doc
>    [licenses, addons, extras]
>  end
>  
> +def merge_recursively a, b
> +  a.merge!(b) {|key, a_item, b_item|
> +    if a_item.class == Hash and b_item.class == Hash

Fixed it in [3f37ef2](https://github.com/NixOS/nixpkgs/pull/208137/commits/3f37ef2d4696087334b646e3003bcb0833a86a32)
