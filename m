From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zarf: init at 0.26.2
Date: Tue, 09 May 2023 19:23:39 +0000
Message-ID: <228557.rc1189043743@nixpkgs.nixlore.dev>
In-Reply-To: <228557.patch.bc861c066c72@nixpkgs.nixlore.dev>
References: <228557@nixpkgs.nixlore.dev> <228557.patch.bc861c066c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228557#discussion_r1189043743
X-GitHub-Login: lilyinstarlight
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

Is this an attempt to disable the `checkPhase`?

If you need to disable checks because they can't run in the sandbox or something, `doCheck = false` is the correct way to do that, but it would be nice to have tests if we can
