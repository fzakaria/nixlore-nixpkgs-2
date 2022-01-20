From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purpur: init at 1.17.1r1428
Date: Thu, 20 Jan 2022 18:55:20 +0000
Message-ID: <150225.rc789063868@nixpkgs.nixlore.dev>
In-Reply-To: <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
References: <150225@nixpkgs.nixlore.dev> <150225.patch.e54ce2616e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150225#discussion_r789063868
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/purpur/default.nix b/pkgs/games/purpur/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  dontUnpack = true;
> +
> +  passthru = {
> +    tests = { inherit (nixosTests) minecraft-server; };
> +  };
> +
> +  meta = with lib; {
> +    description = "Purpur is a drop-in replacement for Paper servers designed for configurability, new fun and exciting gameplay features, and performance built on top of Airplane.";

I think this is a bit long for `meta.description`, though it looks good for `meta.longDescription`. Also, it should not have a period at the end.
```suggestion
    description = "A drop-in replacement for Minecraft Paper servers";
    longDescription = ''
      Purpur is a drop-in replacement for Minecraft Paper servers designed for configurability, new fun and exciting 
      gameplay features, and performance built on top of Airplane.
    '';
