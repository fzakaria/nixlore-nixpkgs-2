From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sat, 02 Dec 2023 05:10:30 +0000
Message-ID: <255185.rc1412724997@nixpkgs.nixlore.dev>
In-Reply-To: <255185.r1760780097@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.r1760780097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1412724997
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,202 @@
> [...]
> +    for slink in $(find $out/opt/. -type l); do
> +      cp -P -n $slink $out/bin || true
> +      rm $slink
> +    done
> +
> +    # Install libraries
> +    mkdir -p $out/lib
> +    mv libjlinkarm.so* $out/lib

Note: shared libraries don't need to be executable on modern systems AFAIK, hence 444 is okay

```suggestion
    install -Dm444 libjlinkarm.so* -t $out/lib
```
