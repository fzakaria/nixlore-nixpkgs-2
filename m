From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Tue, 02 Mar 2021 13:04:56 +0000
Message-ID: <114456.rc585546856@nixpkgs.nixlore.dev>
In-Reply-To: <114456.patch.8fba8ef596a3@nixpkgs.nixlore.dev>
References: <114456@nixpkgs.nixlore.dev> <114456.patch.8fba8ef596a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456#discussion_r585546856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
> @@ -15,19 +14,15 @@ let
> [...]
> +      aarch64-linux = "0s4ph79x17f90jk31wjwk259dk9dmhnmnkxdcn77m191wvf6m3wy";
>      };
>  in
> -stdenv.mkDerivation (rec {
> +stdenv.mkDerivation rec {
>    version = elk7Version;
> -  name = "elasticsearch-${optionalString (!enableUnfree) "oss-"}${version}";
> +  name = "elasticsearch-${version}";

```suggestion
  pname = "elasticsearch";
```
