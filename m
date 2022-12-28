From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] androidenv: fix missing packages in repo json
Date: Wed, 28 Dec 2022 19:51:38 +0000
Message-ID: <208137.rc1058557502@nixpkgs.nixlore.dev>
In-Reply-To: <208137.patch.7962f8d6acad@nixpkgs.nixlore.dev>
References: <208137@nixpkgs.nixlore.dev> <208137.patch.7962f8d6acad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208137#discussion_r1058557502
X-GitHub-Login: numinit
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

a_item.is_a?(Hash) && b_item.is_a?(Hash)
