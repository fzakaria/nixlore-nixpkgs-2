From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Fri, 08 Apr 2022 13:09:45 +0000
Message-ID: <166909.rc846095338@nixpkgs.nixlore.dev>
In-Reply-To: <166909.rc842764402@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.rc842764402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r846095338
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +  ldpath = lib.makeLibraryPath buildInputs
> +    + lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux")
> +      (":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs);
> +
> +  unpackPhase = ''
> +    echo "=== Extracting makeself archive ==="
> +    # find offset from file
> +    offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)

The `grep` command looks inside the installer for how to split included parts. Specifically it returns
```
offset=`head -n 387 "$0" | wc -c | tr -d " "`
```
which must be run as a script.
