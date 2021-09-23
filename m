From: "gfrascadorio" <gfrascadorio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Thu, 23 Sep 2021 23:24:10 +0000
Message-ID: <138894.rc715219468@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc714295497@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc714295497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r715219468
X-GitHub-Login: gfrascadorio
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

I had to 
   outputHashAlgo = "sha256";
otherwise
   error: hash '0fq7v6zlgybg4v6k9wqjlk4gaqgjrpihbnr182vaqriihflav2s8' does not include a type
So is the guideline here that outputHashAlgo is preferred instead of a prefix?
