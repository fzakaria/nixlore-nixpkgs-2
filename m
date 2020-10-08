From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 2.0.7 -> 2.0.8
Date: Thu, 08 Oct 2020 03:04:02 +0000
Message-ID: <99949.rc501421335@nixpkgs.nixlore.dev>
In-Reply-To: <99949.patch.a62081663f15@nixpkgs.nixlore.dev>
References: <99949@nixpkgs.nixlore.dev> <99949.patch.a62081663f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99949#discussion_r501421335
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
> @@ -1,40 +1,33 @@
> [...]
> -    -ldflags=
> -      -X ${t}.Version=${version}
> -      -X ${t}.CommitHash=${src.rev}
> -  '';
> +  vendorSha256 = "19iqvl63g9y6gkzfmv87rrgj4c4y6ngh467ss94rzrhaybj2b2d8";
>  
> -  goDeps = ./deps.nix;
> +  buildFlagsArray = [ "-ldflags=-s -w -X github.com/zyedidia/micro/v2/internal/util.Version=${version} -X github.com/zyedidia/micro/v2/internal/util.CommitHash=${src.rev}" ];

I am a bit curious. Are these flags something required in new versions of Go?
