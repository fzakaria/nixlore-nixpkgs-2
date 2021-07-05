From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Mon, 05 Jul 2021 23:06:28 +0000
Message-ID: <122822.rc664150596@nixpkgs.nixlore.dev>
In-Reply-To: <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r664150596
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/ackee/default.nix b/pkgs/servers/web-apps/ackee/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cat > $out/bin/ackee <<EOF
> +      #!${stdenv.shell}/bin/sh
> +      exec ${nodejs}/bin/node $out/src/index.js
> +    EOF
> +    chmod +x $out/bin/ackee
> +    wrapProgram $out/bin/ackee \
> +      --set NODE_PATH "$out/node_modules"
> +

I think that maybe

```suggestion
    makeWrapper ${nodejs}/bin/node $out/bin/ackee \
      --set NODE_PATH "$out/node_modules" \
      --add-flags "$out/src/index.js"
```

would work for this?
