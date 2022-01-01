From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temurin-bin: init, semeru-bin: init, adoptopenjdk-bin: remove 13, 14, 17
Date: Sat, 01 Jan 2022 14:18:17 +0000
Message-ID: <140364.rc777112584@nixpkgs.nixlore.dev>
In-Reply-To: <140364.rc776891352@nixpkgs.nixlore.dev>
References: <140364@nixpkgs.nixlore.dev> <140364.rc776891352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140364#discussion_r777112584
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -0,0 +1,67 @@
> [...]
> +    jre = result;
> +    home = result;
> +  };
> +
> +  meta = with lib; {
> +    license = licenses.gpl2Classpath;
> +    description = "${brand-name}, prebuilt OpenJDK binary";
> +    platforms = [ "x86_64-darwin" ]; # some inherit jre.meta.platforms

> We should able to filter packages by platform without building it. Since version or other attributes are evaluated lazily, the error is not thrown until the build time. Therefore, we should list actually supported platforms in platforms rather than relying on errors on the build time.

Ok. That's good to know. Thank you.

> Because I don't have M1 Macs, I'm hesitating to add `aarch64-darwin` to `platforms`.

Understandable. I do have a M1 Mac though and thus would appreciate, if we could include `aarch64-darwin` as supported platform. If I could somehow help this effort - e.g. by testing or sth. please let me know.
So far I can at least say, that it builds and runs on my machine :-)

In my above mentioned commit (https://github.com/taku0/nixpkgs/compare/temurin-17...pmenke-de:pmenke-de_temurin-17) - that I changed/updated in the meantime - I also addressed one more thing:

This line in [jdk-linux-base.nix](https://github.com/NixOS/nixpkgs/pull/140364/files#diff-8b64e051aa30db104a76317d4ca010753c1415eb83d5b1e75865b0ba1ac8def7R119) generates some unexpected platform entries, from non-platform like keys in the sources.json:
```nix
platforms = lib.mapAttrsToList (arch: _: arch + "-linux") sourcePerArch
```

```nix
nix-repl> outputs.legacyPackages.x86_64-linux.temurin-bin-11.meta.platforms
[ "aarch64-linux" "armv6l-linux" "armv7l-linux" "packageType-linux" "vmType-linux" "x86_64-linux" ]
```

Maybe sth. like this would be better? - just looking at the expression output; I'm not experienced enough to tell whether this is a "well-written" nix-expression.
```nix
platforms = builtins.map (arch: arch + "-linux") (builtins.filter ( arch: builtins.elem arch (builtins.attrNames lib.systems.parse.cpuTypes) ) (builtins.attrNames sourcePerArch));
```
```nix
nix-repl> outputs.legacyPackages.x86_64-linux.temurin-bin-11.meta.platforms
[ "aarch64-linux" "armv6l-linux" "armv7l-linux" "x86_64-linux" ]
```
