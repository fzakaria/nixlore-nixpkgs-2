From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move GCE config to google-guest-agent
Date: Fri, 04 Feb 2022 12:29:05 +0000
Message-ID: <150837.rc799423768@nixpkgs.nixlore.dev>
In-Reply-To: <150837.patch.6c3dd634ef79@nixpkgs.nixlore.dev>
References: <150837@nixpkgs.nixlore.dev> <150837.patch.6c3dd634ef79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150837#discussion_r799423768
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-guest-agent/default.nix b/pkgs/tools/virtualization/google-guest-agent/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/etc/systemd/system
> +    for i in *.service; do
> +      sed \
> +        -e "s,/usr/bin/,$out/bin/,g" \
> +        -e "s,/bin/true,${coreutils}/bin/true,g" \
> +        "$i" > "$out/etc/systemd/system/$i"
> +    done

same as below.
