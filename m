From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hadoop: package rewrite and module improvements
Date: Fri, 22 Oct 2021 12:34:22 +0000
Message-ID: <141143.rc734499840@nixpkgs.nixlore.dev>
In-Reply-To: <141143.rc734457017@nixpkgs.nixlore.dev>
References: <141143@nixpkgs.nixlore.dev> <141143.rc734457017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141143#discussion_r734499840
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,180 +1,95 @@
> [...]
> +{
> +  # Different version of hadoop support different java runtime versions
> +  # https://cwiki.apache.org/confluence/display/HADOOP/Hadoop+Java+Versions
> +  hadoop_3_3 = common rec {
> +    pname = "hadoop";
> +    version = "3.3.1";
> +    sha256 = "1b3v16ihysqaxw8za1r5jlnphy8dwhivdx2d0z64309w57ihlxxd";
> +    untarDir = "${pname}-${version}";

untarDir is needed here, it's used by libPatches below
