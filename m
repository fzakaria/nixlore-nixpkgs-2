From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck: mark broken on aarch64-darwin
Date: Fri, 10 Feb 2023 04:58:37 +0000
Message-ID: <215575.rc1102274239@nixpkgs.nixlore.dev>
In-Reply-To: <215575.patch.2cc4bbe55387@nixpkgs.nixlore.dev>
References: <215575@nixpkgs.nixlore.dev> <215575.patch.2cc4bbe55387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215575#discussion_r1102274239
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/buck/default.nix b/pkgs/development/tools/build-managers/buck/default.nix
> @@ -40,5 +40,6 @@ stdenv.mkDerivation rec {
>      maintainers = [ maintainers.jgertm maintainers.marsam ];
>      license = licenses.asl20;
>      platforms = platforms.all;
> +    broken = stdenv.system == "aarch64-darwin";

```suggestion
    broken = stdenv.isDarwin && stdenv.isAarch64;
```
