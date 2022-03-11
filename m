From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Fri, 11 Mar 2022 08:24:19 +0000
Message-ID: <162121.rc824486322@nixpkgs.nixlore.dev>
In-Reply-To: <162121.rc819586613@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.rc819586613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r824486322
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

Unfortunately, neither of them works. My debugging capabilities of that are very limited but I was about to observe following errors:
With first solution:
```
 patches = [
    (substituteAll {
      src = ./fix.patch;
      thumbsBinDir = "$out/bin";
    })
  ];
```
`Not a directory : $out/bin/thumbs`


With second solution:
```
 patches = [
    (substituteAll {
      src = ./fix.patch;
      thumbsBinDir = "${placeholder "out"}/bin";
    })
  ];
```
`Not a directory: /nix/store/some-hash-fix.patch/bin/thumbs`

Could it be possible that in the second case we somehow refer to the output of the `substituteAll` function?
