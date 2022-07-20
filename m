From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 20:44:02 +0000
Message-ID: <182015.rc926038214@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc925997957@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc925997957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r926038214
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildPhase = ''
> +    make BUILD_DIR=.
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p -- "$out/lib/lv2"
> +    mv -- "$pname".lv2 "$out/lib/lv2"

@K900 I’ve tried to use different combinations with different arguments. The one that actually worked is this one:

``` sh
    install -D -t "$out/lib/lv2/$pname.lv2/" -- "$pname.lv2"/*
```

But it adds executable flag for every file inside. So this is not an equivalent still. `*.ttl` files do not need to have an executable flag. It feels clumsy to use this command. I don’t remember seeing it used in nixpkgs. Do you think it’s a good idea? Then what would be an actual equivalent to the original mkdir+mv?

```
λ l result-3/lib/lv2/midi-trigger.lv2/
total 28K
dr-xr-xr-x 2 root root   73 Jan  1  1970 .
dr-xr-xr-x 3 root root   30 Jan  1  1970 ..
-r-xr-xr-x 1 root root  208 Jan  1  1970 manifest.ttl
-r-xr-xr-x 1 root root  20K Jan  1  1970 midi-trigger.so
-r-xr-xr-x 1 root root 3.2K Jan  1  1970 midi-trigger.ttl
```

Should be instead:

```
λ l result/lib/lv2/midi-trigger.lv2/
total 28K
dr-xr-xr-x 2 root root   73 Jan  1  1970 .
dr-xr-xr-x 3 root root   30 Jan  1  1970 ..
-r--r--r-- 1 root root  208 Jan  1  1970 manifest.ttl
-r-xr-xr-x 1 root root  20K Jan  1  1970 midi-trigger.so
-r--r--r-- 1 root root 3.2K Jan  1  1970 midi-trigger.ttl
```
