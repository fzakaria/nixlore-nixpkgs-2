From: "orthros" <orthros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Mon, 01 Aug 2022 18:23:24 +0000
Message-ID: <132847.rc934798475@nixpkgs.nixlore.dev>
In-Reply-To: <132847.rc684015968@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.rc684015968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r934798475
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    cp -R * $out/
> +    chmod +x $out/jiri
> +  '';
> +
> +  unpackPhase = ''
> +    mkdir -p $out
> +    unzip -d $out $src
> +  '';

Resolved this with 

```
setSourceRoot = "sourceRoot=`pwd`";
```

since there is no subdirectories that are done in the unpack session
