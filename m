From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Fri, 24 Sep 2021 05:26:30 +0000
Message-ID: <138894.rc715325153@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc714295497@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc714295497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r715325153
X-GitHub-Login: 7c6f434c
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

I am not sure we have guidelines (that would be a written part og the manual), but similar code paths like fetching Cargo dependencies pass `outputHashAlgo = "sha256"` most of the time.
