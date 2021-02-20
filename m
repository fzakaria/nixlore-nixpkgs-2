From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmtc: 0.2.12 -> 0.2.13
Date: Sat, 20 Feb 2021 22:45:08 +0000
Message-ID: <113827.rc579719108@nixpkgs.nixlore.dev>
In-Reply-To: <113827.patch.497ff776a6a3@nixpkgs.nixlore.dev>
References: <113827@nixpkgs.nixlore.dev> <113827.patch.497ff776a6a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113827#discussion_r579719108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mmtc/default.nix b/pkgs/applications/audio/mmtc/default.nix
> @@ -1,17 +1,28 @@
> [...]
> +  cargoSha256 = "06xqh0mqbik00qyg8mn1ddbn15v3pdwvh1agghg22xgx53kmnxb3";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  preFixup = ''
> +    outs=($releaseDir/build/mmtc-*/out/completions)
> +    completions=''${outs[0]}
> +    installShellCompletion $completions/mmtc.{bash,fish}

```suggestion
    completions=($releaseDir/build/mmtc-*/out/completions)
    installShellCompletion ''${outs[0]}/mmtc.{bash,fish}
```
