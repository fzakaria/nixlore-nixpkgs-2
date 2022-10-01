From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] squid: Address security advisories 2022.1 and 2022.2
Date: Sat, 01 Oct 2022 11:36:42 +0000
Message-ID: <193747.rc985089007@nixpkgs.nixlore.dev>
In-Reply-To: <193747.patch.adeda8b9b9dc@nixpkgs.nixlore.dev>
References: <193747@nixpkgs.nixlore.dev> <193747.patch.adeda8b9b9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193747#discussion_r985089007
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
> @@ -11,6 +11,20 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-300xCpFmOuWcKbD4GD8iYjxeb3MYaa95OAWYerlMpBw=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/squid-cache/squid/security/advisories/GHSA-rcg9-7fqm-83mq
> +      # https://www.openwall.com/lists/oss-security/2022/09/23/1
> +      url = "http://www.squid-cache.org/Versions/v5/changesets/SQUID-2022_1.patch";

```suggestion
      name = "CVE-2022-41317.patch";
      url = "http://www.squid-cache.org/Versions/v5/changesets/SQUID-2022_1.patch";
```
