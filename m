From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: add build for JNI libraries
Date: Thu, 23 Sep 2021 14:25:50 +0000
Message-ID: <138894.rc714852575@nixpkgs.nixlore.dev>
In-Reply-To: <138894.rc714295497@nixpkgs.nixlore.dev>
References: <138894@nixpkgs.nixlore.dev> <138894.rc714295497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138894#discussion_r714852575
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

Well, there yeah, but the real question is what's the point of removing the prefix time and time again instead of waiting until stable Nix stops recommeding the encoding you are removing.
