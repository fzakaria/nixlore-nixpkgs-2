From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] etcd: use etcd_3_5, etcd_3_3: mark vulnerable to CVE-2023-32082
Date: Sat, 27 May 2023 10:31:47 +0000
Message-ID: <233678.rc1207863498@nixpkgs.nixlore.dev>
In-Reply-To: <233678.patch.d1dfb73799b3@nixpkgs.nixlore.dev>
References: <233678@nixpkgs.nixlore.dev> <233678.patch.d1dfb73799b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233678#discussion_r1207863498
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.3.nix b/pkgs/servers/etcd/3.3.nix
> @@ -24,8 +24,6 @@ buildGoPackage rec {
>      install -Dm755 bin/* bin/functional/cmd/* -t $out/bin
>    '';
>  
> -  passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };

Need to drop `nixosTests` input from this file as well.
