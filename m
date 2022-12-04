From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa, raspa-data: init at 2.0.47
Date: Sun, 04 Dec 2022 21:59:15 +0000
Message-ID: <186127.rc1039036701@nixpkgs.nixlore.dev>
In-Reply-To: <186127.rc1039016275@nixpkgs.nixlore.dev>
References: <186127@nixpkgs.nixlore.dev> <186127.rc1039016275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186127#discussion_r1039036701
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/raspa/data.nix b/pkgs/applications/science/molecular-dynamics/raspa/data.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p "$examples/share/raspa"
> +    mv examples "$examples/share/raspa"
> +    mkdir -p "$doc/share/raspa"
> +    mv -T "Docs" "$doc/share/raspa/doc"
> +    mkdir "$out"
> +    runHook postInstall
> +  '';
> +  dontFixup = true;

It should be `dontPatchShebangs = true;` to not patch the `run` scripts in the examples.

Updated.
