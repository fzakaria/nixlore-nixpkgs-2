From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnvBubblewrap: escape runScript path
Date: Mon, 08 May 2023 15:43:37 +0000
Message-ID: <230693.rc1187599583@nixpkgs.nixlore.dev>
In-Reply-To: <230693.patch.cd96817b29c9@nixpkgs.nixlore.dev>
References: <230693@nixpkgs.nixlore.dev> <230693.patch.cd96817b29c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230693#discussion_r1187599583
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -111,7 +111,7 @@ let
>    init = run: writeShellScript "${name}-init" ''
>      source /etc/profile
>      ${createLdConfCache}
> -    exec ${run} "$@"
> +    exec "${run}" "$@"

```suggestion
    exec ${lib.escapeShellArg run} "$@"
```

Not sure if it works.
