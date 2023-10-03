From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eunomia-cc: init at 1.0.11
Date: Tue, 03 Oct 2023 09:30:39 +0000
Message-ID: <212119.rc1343804265@nixpkgs.nixlore.dev>
In-Reply-To: <212119.r1654737203@nixpkgs.nixlore.dev>
References: <212119@nixpkgs.nixlore.dev> <212119.r1654737203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212119#discussion_r1343804265
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix b/pkgs/development/compilers/eunomia-bpf/eunomia-cc/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  preBuild = ''
> +    rm compiler/cmd/build.rs # requires network access
> +    export OUT_DIR=$(pwd)
> +    mkdir -p $OUT_DIR/workspace/{include,bin}
> +    cp -r ${vmlinux} $OUT_DIR/workspace/include/vmlinux

Reading this now, makes me thing you don't have to create a derivation out of `vmlinux`, you can simply copy directly the files as so:


```nix
# top of the file
{ # argument list...
}:

let
  vmlinux-headers = fetchFromGitHub {
    # ...
  };
  # ...

in stdenv.mkDerivation {
  preBuild = ''
    cp -r ${vmlinux-headers} $OUT_DIR/workspace/include/vmlinux
  '';
};
