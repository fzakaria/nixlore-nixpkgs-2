From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickable: 7.4.0 -> 7.11.0
Date: Mon, 06 Feb 2023 00:25:03 +0000
Message-ID: <214717.rc1096840831@nixpkgs.nixlore.dev>
In-Reply-To: <214717.patch.7a0b564c30bd@nixpkgs.nixlore.dev>
References: <214717@nixpkgs.nixlore.dev> <214717.patch.7a0b564c30bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214717#discussion_r1096840831
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
> @@ -1,43 +1,62 @@
> [...]
> +    "test_launch"
> +    "test_devices"
> +    "test_install"
> +    "test_skip_container_mode"
> +  ] ++
> +    # There are no docker images available for the aarch64 architecutre
> +    # which are required for tests.
> +    lib.optionals (stdenv.isAarch64 == "aarch64-darwin") [

```suggestion
    lib.optionals stdenv.isAarch64 [
```
