From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: init at 0.0.0+unstable=2021-09-26
Date: Thu, 30 Sep 2021 15:07:29 +0000
Message-ID: <139573.rc719503426@nixpkgs.nixlore.dev>
In-Reply-To: <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
References: <139573@nixpkgs.nixlore.dev> <139573.patch.53527927eb4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139573#discussion_r719503426
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +     runHook preInstall
> +
> +     mkdir -p $out/bin/
> +     cp BQN -t $out/bin/
> +     ln -s $out/bin/BQN $out/bin/bqn

```suggestion
     mv $out/bin/BQN $out/bin/bqn
```

Or is that name commonly used? binaries should always be lower cased.
