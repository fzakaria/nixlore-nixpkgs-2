From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Sat, 02 Dec 2023 05:06:35 +0000
Message-ID: <255185.rc1412724639@nixpkgs.nixlore.dev>
In-Reply-To: <255185.r1760780097@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.r1760780097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1412724639
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,202 @@
> [...]
> +    mkdir -p $out/share/docs
> +    mv Doc/* $out/share/docs
> +    mkdir -p $out/share/examples
> +    mv Samples/* $out/share/examples
> +
> +    # Install udev rule
> +    mkdir -p $out/lib/udev/rules.d
> +    mv 99-jlink.rules $out/lib/udev/rules.d/

```suggestion
    mkdir -p $out/share
    mv Doc $out/share/docs
    mv Samples $out/share/examples

    # Install udev rules
    install -Dm444 99-jlink.rules -t $out/lib/udev/rules.d/
```
