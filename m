From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [WIP] Peertube package (opening for collaboration+help)
Date: Fri, 10 Sep 2021 06:21:47 +0000
Message-ID: <137220.rc705924272@nixpkgs.nixlore.dev>
In-Reply-To: <137220.patch.a5e8a4e9e0c2@nixpkgs.nixlore.dev>
References: <137220@nixpkgs.nixlore.dev> <137220.patch.a5e8a4e9e0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137220#discussion_r705924272
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    src = source;
> +    phases = [ "unpackPhase" "patchPhase" "installPhase" ];
> +    patches = [ ./fix_yarn_lock.patch ];
> +    installPhase = ''
> +      mkdir $out
> +      cp -a . $out/
> +    '';
> +  };

```suggestion
```

I've just confirmed, if you use a yarn.nix file, the patching of the yarn.lock is not necessary.
tested on darwin.
