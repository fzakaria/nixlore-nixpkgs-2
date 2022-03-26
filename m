From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Sat, 26 Mar 2022 20:53:48 +0000
Message-ID: <147388.rc835810794@nixpkgs.nixlore.dev>
In-Reply-To: <147388.rc835628076@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev> <147388.rc835628076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#discussion_r835810794
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd-autopilot/default.nix b/pkgs/applications/networking/cluster/argocd-autopilot/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "argoproj-labs";
> +    repo = "argocd-autopilot";
> +    rev = "v${version}";
> +    sha256 = "sha256-tggE1T+oD/dJS9tD9xOExjhy+T1GDd0vwTerD3P2KvA=";
> +  };
> +
> +  vendorSha256 = "sha256-UqZB3PknZrcgClZjpuFr9iLu1netwauTg/LpWoIVB0I=";

> for some reason, darwin doesn't like this. Generally this is from unicode being in file names or two file paths only differing by capitalizaiton.
> 
> ```
> installing
> hash mismatch in fixed-output derivation '/nix/store/sfc82855k4qxig2lk20jrvfmmsc6mw6w-argocd-autopilot-0.3.0-go-modules':
>   wanted: sha256:0hh72n15msgjhf9sphddfzbfw8pndghscqsn18hbfri7z7f439jj
>   got:    sha256:13020nyz9jp3hghaziz9sqnvbk6spwm5xmxbhdjyv1sspj4xawsi
> cannot build derivation '/nix/store/hxc62vf7k5l007pfs7y77g9wdyqfg114-argocd-autopilot-0.3.0.drv': 1 dependencies couldn't be built
> error: build of '/nix/store/hxc62vf7k5l007pfs7y77g9wdyqfg114-argocd-autopilot-0.3.0.drv' failed
> ```

Any tip to track down the case?

Also TIL for MacOS...
