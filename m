From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: 1.15.1 -> 1.17.0 and opx activation
Date: Sat, 14 Jan 2023 11:46:22 +0000
Message-ID: <202873.rc1070254678@nixpkgs.nixlore.dev>
In-Reply-To: <202873.patch.0ac476fae0ec@nixpkgs.nixlore.dev>
References: <202873@nixpkgs.nixlore.dev> <202873.patch.0ac476fae0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202873#discussion_r1070254678
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfabric/default.nix b/pkgs/development/libraries/libfabric/default.nix
> @@ -1,24 +1,36 @@
> [...]
> +, pkg-config
> +, autoreconfHook
> +, libpsm2
> +, libuuid
> +, numactl
> +, enablePsm2 ? (stdenv.isx86_64 && stdenv.isLinux)
> +, enableOpx ? (stdenv.isx86_64 && stdenv.isLinux)
> +}:

New convention is to group inputs with their switches:
```suggestion
, enablePsm2 ? (stdenv.isx86_64 && stdenv.isLinux)
, libpsm2
, enableOpx ? (stdenv.isx86_64 && stdenv.isLinux)
, libuuid
, numactl
}:
```
