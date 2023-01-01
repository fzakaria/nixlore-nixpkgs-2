From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 06:44:37 +0000
Message-ID: <208537.rc1059712349@nixpkgs.nixlore.dev>
In-Reply-To: <208537.patch.680309fc9ca3@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.patch.680309fc9ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059712349
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -559,10 +559,22 @@ rec {
> [...]
> +    , meta ? { }
> +    , passthru ? { }
> +    , deps ? [ ]
> +    # hooks go in nativeBuildInput so these will be nativeBuildInput
> +    , propagatedBuildInputs ? [ ]
> +    # these will be buildInputs
> +    , depsTargetTargetPropagated ? [ ]
> +    }: script:

Improve legibility:

```suggestion
    }:
    script:
```
