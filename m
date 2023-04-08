From: "taylor1791" <taylor1791@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-lambda: from 0.13.0 to 0.18.1
Date: Sat, 08 Apr 2023 18:38:15 +0000
Message-ID: <224814.rc1161144254@nixpkgs.nixlore.dev>
In-Reply-To: <224814.rc1159074423@nixpkgs.nixlore.dev>
References: <224814@nixpkgs.nixlore.dev> <224814.rc1159074423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224814#discussion_r1161144254
X-GitHub-Login: taylor1791
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
> @@ -10,13 +10,13 @@
> [...]
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-JwrTwCn4qXcjXjy4cPYM3WCblJS0J5Xxnc6WESMwCpU=";
> +    sha256 = "sha256-un+GQflxhMHCMH5UEeUVsYx59ryn7MR4ApooeOuhccc=";
>    };
>  
>    cargoSha256 = "sha256-p3q5S6IFQQgNp/MHGSUE1DVLFyMLWDTv/dxrUACKSWo=";

@calavera A few members of the community responded. This answer in particular made made me think about nixpkgs differently. There were a few more tactical answers about supported architectures and trust that were also valuable.

> [nixpkgs] as an ecosystem, and not a package manger, you can do thing like change version of rust compiler, change version of llvm that rust uses and so on, and so you would expect that rust crates are all using/build with versions of libraries from nixpkgs

Do they convince you we shouldn't use the pre-compiled static binaries?

@waynevanson I fixed the failing tests and disabled a few new ones that reach out to the network. I also switched out the IFD that @alyssais mentioned. I pushed these changes to [taylor1791/nixpkgs!update-cargo-lambda](https://github.com/taylor1791/nixpkgs/commit/0289762e1d7aae3f45a759c3545b5b5d74d2736d). Given the work you have done, it feels appropriate for you to receive credit. If you agree, feel free to incorporate the changes from the branch I pushed.
