From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Sat, 08 Jul 2023 08:14:59 +0000
Message-ID: <201562.rc1257154692@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1256474716@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1256474716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1257154692
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +
> +  buildInputs = [
> +    llvmPackages.libunwind
> +  ];
> +  nativeBuildInputs = [
> +    cmake
> +    git

Seems like it's primarily used for version detection here: https://github.com/osquery/osquery/blob/5.5.1/cmake/options.cmake#L8

Overriding the CMake variable might solve this.
