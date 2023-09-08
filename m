From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redisinsight: init at 2.30.0
Date: Fri, 08 Sep 2023 19:15:27 +0000
Message-ID: <252557.rc1320247442@nixpkgs.nixlore.dev>
In-Reply-To: <252557.patch.5942921df746@nixpkgs.nixlore.dev>
References: <252557@nixpkgs.nixlore.dev> <252557.patch.5942921df746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252557#discussion_r1320247442
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/redisinsight/default.nix b/pkgs/development/tools/redisinsight/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +    substituteInPlace redisinsight/api/config/default.ts \
> +      --replace "process['resourcesPath']" "\"$out/share/redisinsight\"" \
> +
> +    runHook postConfigure
> +  '';
> +
> +  dontPatchShebangs = true;

This could use a comment explaining why that's necessary.
