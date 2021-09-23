From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Thu, 23 Sep 2021 14:10:18 +0000
Message-ID: <138894.rc714836992@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc714295497@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc714295497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714836992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/sleuthkit/default.nix b/pkgs/tools/system/sleuthkit/default.nix
> @@ -1,9 +1,47 @@
> [...]
> +        cp -r bindings/java/lib $out/bindings/java
> +        mkdir -m 755 -p $out/case-uco/java
> +        cp -r case-uco/java/lib $out/case-uco/java
> +        cp -r $IVY_HOME/lib $out
> +        chmod -R 755 $out/lib
> +    '';
> +    outputHashMode = "recursive";
> +    outputHash = "sha256:0fq7v6zlgybg4v6k9wqjlk4gaqgjrpihbnr182vaqriihflav2s8";

Then they should be converted like it was done several times in the past in treewide commits.

Ah, I think I get now to what you refer: If you are using hash then the prefix is required but hash should only be used for SRI hashes and right now we prefer sha256 anyway to be compatible with older tools and such.
