From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smug: add man page
Date: Sun, 27 Mar 2022 10:24:04 +0000
Message-ID: <162801.rc835884941@nixpkgs.nixlore.dev>
In-Reply-To: <162801.patch.74aa8edfbee5@nixpkgs.nixlore.dev>
References: <162801@nixpkgs.nixlore.dev> <162801.patch.74aa8edfbee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162801#discussion_r835884941
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/smug/default.nix b/pkgs/tools/misc/smug/default.nix
> @@ -9,12 +9,20 @@ buildGoModule rec {
> [...]
>      sha256 = "178125835dhnaq9k42yv4pfxpyhgb5179wrxkimb59fy0nk8jzx8";
>    };
>  
>    vendorSha256 = "1rba5rpvlr8dyhj145b5i57pm4skfpj3vm7vydkn79k6ak6x985x";
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  ldflags = [ "-X=main.version=${version}" ];

```suggestion
  ldflags = [ "-s" "-w" "-X=main.version=${version}" ];
```
