From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcpdump: Filter Darwin from supported platforms
Date: Sat, 12 Mar 2022 20:55:26 +0000
Message-ID: <163888.rc825349577@nixpkgs.nixlore.dev>
In-Reply-To: <163888.patch.cd74397f7962@nixpkgs.nixlore.dev>
References: <163888@nixpkgs.nixlore.dev> <163888.patch.cd74397f7962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163888#discussion_r825349577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
> @@ -26,6 +26,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.tcpdump.org/";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ globin ];
> -    platforms = platforms.unix;
> +    platforms = with platforms; filter (p: ! elem p darwin) unix;

```suggestion
    platforms = platforms.unix;
    badPlatforms = platforms.darwin;
```
