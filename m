From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sat, 13 Nov 2021 22:50:42 +0000
Message-ID: <145795.rc748774357@nixpkgs.nixlore.dev>
In-Reply-To: <145795.patch.b1ab8dcdec20@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev> <145795.patch.b1ab8dcdec20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#discussion_r748774357
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.4.nix b/pkgs/servers/etcd/3.4.nix
> @@ -26,6 +26,8 @@ buildGoModule rec {
>      install -Dm755 bin/* bin/functional/cmd/* -t $out/bin
>    '';
>  
> +  passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };

Pointless to add this as it is a no op. Only `etcd` is tested, not the versioned packages.

The test will also fail for >= 3.4.

```suggestion
```
