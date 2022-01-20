From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purpur: init at 1.17.1r1428
Date: Thu, 20 Jan 2022 18:48:08 +0000
Message-ID: <150225.rc789058536@nixpkgs.nixlore.dev>
In-Reply-To: <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
References: <150225@nixpkgs.nixlore.dev> <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150225#discussion_r789058536
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/purpur/default.nix b/pkgs/games/purpur/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  build = "1428";
> +in
> +stdenv.mkDerivation {
> +  pname = "purpur";
> +  version = "${version}r${build}";
> +
> +  src = fetchurl {
> +    url = "https://api.purpurmc.org/v2/purpur/${version}/${build}/download";

```suggestion
    url = "https://api.purpurmc.org/v2/purpur/${builtins.replaceStrings [ "r" ] [ "/" ] version}/download";
```
