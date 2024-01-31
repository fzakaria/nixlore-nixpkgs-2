From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add vagrant-aws plugin
Date: Wed, 31 Jan 2024 20:44:01 +0000
Message-ID: <144799.rc1473440839@nixpkgs.nixlore.dev>
In-Reply-To: <144799.patch.1bec56c0f3df@nixpkgs.nixlore.dev>
References: <144799@nixpkgs.nixlore.dev> <144799.patch.1bec56c0f3df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144799#discussion_r1473440839
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -1,7 +1,10 @@
>  { stdenv, lib, fetchurl, buildRubyGem, bundlerEnv, ruby, libarchive
> -, libguestfs, qemu, writeText, withLibvirt ? stdenv.isLinux
> +, libguestfs, qemu, writeText, withLibvirt ? stdenv.isLinux, withAws ? false
>  }:
>  
> +# dependencies of these two plugins conflict
> +assert !(withLibvirt && withAws);

It is still the case in 2024 and what command did you use to generate the gemset ? Also use throwIf instead of assert
