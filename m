From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomsocks: fix build tag
Date: Sun, 14 May 2023 21:13:39 +0000
Message-ID: <230615.rc1193210154@nixpkgs.nixlore.dev>
In-Reply-To: <230615.patch.211f15a271fe@nixpkgs.nixlore.dev>
References: <230615@nixpkgs.nixlore.dev> <230615.patch.211f15a271fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230615#discussion_r1193210154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phantomsocks/default.nix b/pkgs/tools/networking/phantomsocks/default.nix
> @@ -1,6 +1,14 @@
>  { lib
>  , buildGoModule
>  , fetchFromGitHub
> +, stdenv
> +, libpcap
> +# If is not linux use pcap by default, we do not build when user override the rawsocket on. Can not to build when both use pcap and rawsocket tags.
> +, pcap ? (!stdenv.isLinux && !rawsocket)
> +# If is linux use raw socket by default, we do not build when user override the pcap on.

```suggestion
# Cann't be build with both pcap and rawsocket tags
, pcap ? (!stdenv.isLinux && !rawsocket)
```

we don't need to comment obvious things
