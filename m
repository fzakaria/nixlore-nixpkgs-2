From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Thu, 21 Oct 2021 00:57:43 +0000
Message-ID: <142371.rc733245499@nixpkgs.nixlore.dev>
In-Reply-To: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r733245499
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wimpysworld";
> +    repo = "quickemu";
> +    rev = "${version}";
> +    sha256 = "sha256-aAu3BrGcz3FyLLlt4f87EeAbmZ3W20p/oSn5syHdvbM=";
> +  };
> +  installPhase = ''
> +    install -Dm755 -t "$out/bin" quickemu quickget macrecovery

```suggestion
    runHook preInstall
    install -Dm755 -t "$out/bin" quickemu quickget macrecovery
    runHook postInstall
```

You have to make sure you run the pre/post hook when overriding a whole phase, otherwise you will break the workflow of a user that overrides the package by adding a `preInstall` or `postInstall` phase.
