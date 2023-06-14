From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Wed, 14 Jun 2023 08:21:40 +0000
Message-ID: <235466.rc1229210687@nixpkgs.nixlore.dev>
In-Reply-To: <235466.rc1228714021@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev> <235466.rc1228714021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#discussion_r1229210687
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/semgrep-core.nix b/pkgs/tools/security/semgrep/semgrep-core.nix
> @@ -1,21 +1,48 @@
> [...]
> +    unzip
> +  ];
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +    unzip $src
> +    runHook postUnpack
> +  '';

Tried it and yeah the unzip unpacker checks for a `.zip` extension.

I guess we could modify it to accept `.whl` and maybe `.ZIP` while we're at it

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/archivers/unzip/setup-hook.sh#L3
