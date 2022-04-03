From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatweb: init at 0.5.5
Date: Sun, 03 Apr 2022 12:53:28 +0000
Message-ID: <166870.rc841218348@nixpkgs.nixlore.dev>
In-Reply-To: <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
References: <166870@nixpkgs.nixlore.dev> <166870.patch.9b09e3f7ad53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166870#discussion_r841218348
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/whatweb/default.nix b/pkgs/tools/security/whatweb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    runHook preInstall
> +
> +    raw=$out/share/whatweb/whatweb
> +    rm $out/bin/whatweb
> +    cat << EOF >> $out/bin/whatweb
> +  #!/bin/sh -e
> +  exec ${gems}/bin/bundle exec ${ruby}/bin/ruby "$raw" "\$@"
> +  EOF

```suggestion
    #!/bin/sh -e
    exec ${gems}/bin/bundle exec ${ruby}/bin/ruby "$raw" "\$@"
    EOF
```
If indentation doesn't break this then it should be indented like the rest.
