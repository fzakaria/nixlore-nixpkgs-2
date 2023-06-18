From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Sun, 18 Jun 2023 11:38:14 +0000
Message-ID: <215316.rc1233261108@nixpkgs.nixlore.dev>
In-Reply-To: <215316.patch.f17386111e6b@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev> <215316.patch.f17386111e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#discussion_r1233261108
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34882,14 +34884,16 @@ with pkgs;
>  
>    transcribe = callPackage ../applications/audio/transcribe { };
>  
> -  transmission = callPackage ../applications/networking/p2p/transmission { };
> -  libtransmission = transmission.override {
> +  transmission_4 = callPackage ../applications/networking/p2p/transmission { };
> +  transmission_3 = callPackage ../applications/networking/p2p/transmission/3.x.nix { };
> +  libtransmission_4 = transmission.override {

This should be `transmission_4`, right?
```suggestion
  libtransmission_4 = transmission_4.override {
```
