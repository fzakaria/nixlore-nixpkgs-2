From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hilbish: fix paths
Date: Thu, 07 Oct 2021 19:44:18 +0000
Message-ID: <140817.rc724481172@nixpkgs.nixlore.dev>
In-Reply-To: <140817.patch.5ed4736b2733@nixpkgs.nixlore.dev>
References: <140817@nixpkgs.nixlore.dev> <140817.patch.5ed4736b2733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140817#discussion_r724481172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hilbish/default.nix b/pkgs/shells/hilbish/default.nix
> @@ -8,13 +8,31 @@ buildGoModule rec {
> [...]
>  
>    vendorSha256 = "sha256-8l+Kb1ADMLwv0Hf/ikok8eUcEEST07rhk8BjHxJI0lc=";
>  
>    buildInputs = [ readline ];
>  
> +  ldflags = [ "-s" "-w" ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
