From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Tue, 08 Mar 2022 17:04:29 +0000
Message-ID: <162121.rc821878467@nixpkgs.nixlore.dev>
In-Reply-To: <162121.rc819586613@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.rc819586613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r821878467
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/thumbs/default.nix b/pkgs/tools/misc/thumbs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-6htKiXMMyYRFefJzvDnmdx3CJ3XL8zONhGlV2wcbr9g=";
> +
> +  patches = [ ./fix.patch ];
> +  postPatch = ''
> +    substituteInPlace src/swapper.rs --replace '@@thumbs-bin-dir@@' $out/bin
> +  '';

I am not sure if it is possible, at last I haven't found a way to do this. The substitution uses `out` but I cannot use it as a nix variable because the derivation hasn't been created yet. 

Following code correctly complains about `out` being undefined:
```
 patches = [
    (substituteAll {
      src = ./fix.patch;
      thumbsBinDir = "${out}/bin";
    })
  ];
```

Am I missing something?
