From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endlessh-go: 20220308.1 -> 20220710
Date: Sat, 16 Jul 2022 16:46:13 +0000
Message-ID: <181741.rc922698974@nixpkgs.nixlore.dev>
In-Reply-To: <181741.patch.d654eccd4acd@nixpkgs.nixlore.dev>
References: <181741@nixpkgs.nixlore.dev> <181741.patch.d654eccd4acd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181741#discussion_r922698974
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/endlessh-go/default.nix b/pkgs/servers/endlessh-go/default.nix
> @@ -1,26 +1,34 @@
> [...]
>  
>    proxyVendor = true;
>  
> +  ldflags = [ "-s" "-w" ];
> +
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };

Why is this needed? At first glance it looks like that `nix-update` would work.
