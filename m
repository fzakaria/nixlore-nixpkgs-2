From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sat, 18 Mar 2023 01:41:46 +0000
Message-ID: <194942.rc1140893141@nixpkgs.nixlore.dev>
In-Reply-To: <194942.rc1140886534@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.rc1140886534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r1140893141
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    x86_64-windows = "7ba3629f6d052d4947629da158482ec30ee6efe90fdf8ca3b79a8f6a04e4935a";
> +  }.${system} or throwSystem;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "balena-cli";
> +  version = "15.1.1";
> +
> +  src = fetchurl {

~~Yep. What's a good way to compute the SHA for use with fetchzip? I just tried and due to it uncompressing before comparing SHA's, the archive SHA is no longer valid. If I generate a SHA for the uncompressed directory, won't it differ between platforms/filesystems?~~

I used `nix-prefetch-url --unpack <url-of-archive>` for each platform
