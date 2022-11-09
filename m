From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blocky: embed version info
Date: Wed, 09 Nov 2022 11:48:35 +0000
Message-ID: <200215.rc1017833658@nixpkgs.nixlore.dev>
In-Reply-To: <200215.rc1017805021@nixpkgs.nixlore.dev>
References: <200215@nixpkgs.nixlore.dev> <200215.rc1017805021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200215#discussion_r1017833658
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/blocky/default.nix b/pkgs/applications/networking/blocky/default.nix
> @@ -21,6 +21,8 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-fsMBL9qyhIrV6eAsqpSaNniibMdYRVBnl2KCzStvMGQ=";
>  
> +  ldflags = [ "-X github.com/0xERR0R/blocky/util.Version=${version}" ];

@SuperSandro2000: Thanks, I didn't know. (I couldn't find `-w` option in `man ld`, but apparently it disables DWARF debug info.) But I feel that's off topic for "embed version info". Longer term, maybe `ldflags = ["-s" "-w"]` is something buildGoModule should default to?
