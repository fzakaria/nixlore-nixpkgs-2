From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Mon, 03 Jul 2023 00:52:41 +0000
Message-ID: <223144.rc1249960579@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#discussion_r1249960579
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -350,6 +350,62 @@ rec {
> [...]
> +          buildInputs = [ argbash ];
> +        } ''
> +        # Run argbash on the input
> +        argbash -o "argbashed-script.sh" "${templateFile}"
> +
> +        # Copy the output script to the $out directory
> +        mkdir -p $out
> +        cp "argbashed-script.sh" "$out/argbashed-script.sh"

```suggestion
        # Run argbash on the input
        argbash -o "$out" "${templateFile}"
```

That makes it simpler.
