From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Fri, 25 Feb 2022 04:27:09 +0000
Message-ID: <158613.rc814466055@nixpkgs.nixlore.dev>
In-Reply-To: <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r814466055
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,23 +1,41 @@
> [...]
> +        url = "mirror://apache/hadoop/common/hadoop-${version}/hadoop-${version}${platformUrlSuffix}.tar.gz";
> +        sha256 = sha256.${stdenv.system};
>        };
> +      doCheck = true;
>  
>        nativeBuildInputs = [ makeWrapper ]
> -        ++ optional (nativeLibs != [] || libPatches != "") [ autoPatchelfHook ];
> +        ++ optional (stdenv.isLinux && (nativeLibs != [ ] || libPatches != "")) [ autoPatchelfHook ];

This change might not be necessary. As we saw when you removed it, `autoPatchelfHook` doesn't run on darwin anyway.
