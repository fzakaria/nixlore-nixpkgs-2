From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCrate: fix registryDl
Date: Sun, 28 May 2023 17:47:34 +0000
Message-ID: <234649.rc1208612449@nixpkgs.nixlore.dev>
In-Reply-To: <234649.rc1208610627@nixpkgs.nixlore.dev>
References: <234649@nixpkgs.nixlore.dev> <234649.rc1208610627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234649#discussion_r1208612449
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
> @@ -17,4 +17,4 @@ assert pname == null || pname == crateName;
>    url = "${registryDl}/${crateName}/${version}/download";
>  } // lib.optionalAttrs unpack {
>    extension = "tar.gz";
> -} // removeAttrs args [ "crateName" "pname" "version" "unpack" ])
> +} // removeAttrs args [ "crateName" "pname" "registryDl" "version" "unpack" ])

I just followed the order of the inputs, tbh I don't really remember why I ordered inputs like that
