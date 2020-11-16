From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools-lunarg: init at 1.2.141.0
Date: Mon, 16 Nov 2020 17:12:23 +0000
Message-ID: <103957.rc524434598@nixpkgs.nixlore.dev>
In-Reply-To: <103957.patch.b2fae2dbdfae@nixpkgs.nixlore.dev>
References: <103957@nixpkgs.nixlore.dev> <103957.patch.b2fae2dbdfae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103957#discussion_r524434598
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix b/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +assert version == vulkan-headers.version;
> +
> +stdenv.mkDerivation rec {
> +  pname = "vulkan-tools-lunarg";
> +  # The version must match that in vulkan-headers
> +  inherit version;
> +
> +  src = fetchFromGitHub {

```suggestion
  src = (assert versoin == vulkan-headers.version; fetchFromGitHub {
```
