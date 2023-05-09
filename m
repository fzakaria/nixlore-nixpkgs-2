From: "ragingpastry" <ragingpastry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zarf: init at 0.26.2
Date: Tue, 09 May 2023 19:48:11 +0000
Message-ID: <228557.rc1189066136@nixpkgs.nixlore.dev>
In-Reply-To: <228557.rc1189043743@nixpkgs.nixlore.dev>
References: <228557@nixpkgs.nixlore.dev> <228557.rc1189043743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228557#discussion_r1189066136
X-GitHub-Login: ragingpastry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/zarf/default.nix b/pkgs/applications/networking/cluster/zarf/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-vtfrcUKU4ELtJawJGugUxoQEgIZVjNNck8XzOyEWroo=";
> +  preBuild = ''
> +    mkdir -p build/ui
> +    touch build/ui/index.html
> +  '';
> +
> +  checkPhase = "";

And apologies, I forgot to answer the second part of that. The tests make a bunch of network requests to pull down external resources, so I think we have to disable them.
