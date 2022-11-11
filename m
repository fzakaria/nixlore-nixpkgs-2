From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mtpfs: mark as broken on darwin
Date: Fri, 11 Nov 2022 08:29:15 +0000
Message-ID: <200657.rc1019988530@nixpkgs.nixlore.dev>
In-Reply-To: <200657.patch.8e6c833c855b@nixpkgs.nixlore.dev>
References: <200657@nixpkgs.nixlore.dev> <200657.patch.8e6c833c855b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200657#discussion_r1019988530
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/go-mtpfs/default.nix b/pkgs/tools/filesystems/go-mtpfs/default.nix
> @@ -29,5 +29,6 @@ buildGoModule rec {
>      homepage = "https://github.com/hanwen/go-mtpfs";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ aaronjheng ];
> +    broken = (stdenv.isDarwin && setenv.isx86_64);

also broken on aarch64-darwin https://hydra.nixos.org/build/198390352
```suggestion
    broken = stdenv.isDarwin;
```
