From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: patch for CVE-2022-3647
Date: Fri, 11 Nov 2022 22:14:38 +0000
Message-ID: <200696.rc1020588094@nixpkgs.nixlore.dev>
In-Reply-To: <200696.patch.c1135fc57de1@nixpkgs.nixlore.dev>
References: <200696@nixpkgs.nixlore.dev> <200696.patch.c1135fc57de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200696#discussion_r1020588094
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/redis/default.nix b/pkgs/servers/nosql/redis/default.nix
> @@ -14,6 +14,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-ZwVMw3tYwSXfk714AAJh7A70Q2omtA84Jix4DlYxXMM=";
>    };
>  
> +  patches = [
> +    # https://nvd.nist.gov/vuln/detail/CVE-2022-3647
> +    (fetchpatch {
> +      url = "https://github.com/redis/redis/commit/0bf90d944313919eb8e63d3588bf63a367f020a3.patch";

```suggestion
      name = "CVE-2022-3647.patch";
      url = "https://github.com/redis/redis/commit/0bf90d944313919eb8e63d3588bf63a367f020a3.patch";
```
