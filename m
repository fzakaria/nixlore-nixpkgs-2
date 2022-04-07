From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: init at 2021-12-14
Date: Thu, 07 Apr 2022 01:22:18 +0000
Message-ID: <167618.rc844556747@nixpkgs.nixlore.dev>
In-Reply-To: <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
References: <167618@nixpkgs.nixlore.dev> <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167618#discussion_r844556747
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    url = "https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git";
> +    rev = "cdd7d8cc0109bb8e2a0a04c5fe904b5ad4f07a80";
> +    sha256 = "0gp0fq130q7m5z1gppan4cd5ip2zxr7hjx4z9aysjy0nj584rihk";
> +  };
> +
> +  # x86: Fixed Unable to execute init process since glibc version 2.33
> +  patches = [ (fetchurl {
> +    url = "https://github.com/kvmtool/kvmtool/pull/5.patch";

This url is not immutable, try use links to individual commits such as https://github.com/kvmtool/kvmtool/commit/20c04c3c4936bc168966e01b636e42950fda7628.patch
