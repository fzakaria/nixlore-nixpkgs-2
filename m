From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan: 1.2.176 -> 1.2.182
Date: Wed, 28 Jul 2021 12:24:26 +0000
Message-ID: <131299.rc678250113@nixpkgs.nixlore.dev>
In-Reply-To: <131299.rc675994262@nixpkgs.nixlore.dev>
References: <131299@nixpkgs.nixlore.dev> <131299.rc675994262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131299#discussion_r678250113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,23 +1,23 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "KhronosGroup";
> -    repo = "Vulkan-Loader";
> -    rev = "sdk-${version}";
> -    sha256 = "0w9i2pliw4ccmjyfzff4i2f3hxwsfd54jg7ahv2v634qmx59bsbi";
> -  };
> +  src = (assert version == vulkan-headers.version;

> that nix keeps using the old source because some fixed output drv with that hash already exists.

We could work around that by supplying the version in the name to the fetcher but we can also use the assert. Either should work.
