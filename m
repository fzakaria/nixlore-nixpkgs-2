From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: init at unstable-2021-05-15
Date: Thu, 13 May 2021 20:59:17 +0000
Message-ID: <122885.rc632100795@nixpkgs.nixlore.dev>
In-Reply-To: <122885.patch.db8a884d4b79@nixpkgs.nixlore.dev>
References: <122885@nixpkgs.nixlore.dev> <122885.patch.db8a884d4b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122885#discussion_r632100795
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/fancy-motd/default.nix b/pkgs/tools/system/fancy-motd/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    # does not work on nixos
> +    rm modules/41-updates
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp motd.sh $out/bin/motd

```suggestion
    install -D motd.sh $out/bin/motd
```

same for the later mkdir && cp pairs
