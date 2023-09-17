From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: expose config.h used in the build
Date: Sun, 17 Sep 2023 06:12:57 +0000
Message-ID: <252235.rc1328050104@nixpkgs.nixlore.dev>
In-Reply-To: <252235.rc1309571485@nixpkgs.nixlore.dev>
References: <252235@nixpkgs.nixlore.dev> <252235.rc1309571485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252235#discussion_r1328050104
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
>      ./0007-Fix-link-args-on-darwin.patch
>    ];
>  
> -  outputs = [ "out" "dev" ];
> +  outputs = [ "out" "dev" "config-header" ];

It doesn't even build now
```
/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh: line 113: config-header: invalid variable name
```

To me somewhere in the .dev output still sounds better.  I can't see why not.  And in my eyes, adding a small file (5KB here) into an existing output is smaller overhead than creating a new output; .dev shouldn't even get retained in runtime closures.
