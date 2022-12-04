From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspa, raspa-data: init at 2.0.47
Date: Sun, 04 Dec 2022 21:28:10 +0000
Message-ID: <186127.rc1039032762@nixpkgs.nixlore.dev>
In-Reply-To: <186127.rc1039016008@nixpkgs.nixlore.dev>
References: <186127@nixpkgs.nixlore.dev> <186127.rc1039016008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186127#discussion_r1039032762
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/raspa/default.nix b/pkgs/applications/science/molecular-dynamics/raspa/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +          exampleDirWritable="$(basename "$exampleDir")"
> +          cp -rT "$exampleDir" "./$exampleDirWritable"
> +          chmod u+rw -R "$exampleDirWritable"
> +          cd "$exampleDirWritable"
> +          ${raspa}/bin/simulate
> +        ''
> +    )
> +    { };

Should we then make `raspa` and `raspa-data` as input parameters of the `raspa` derivation?
