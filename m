From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Thu, 15 Jul 2021 23:58:51 +0000
Message-ID: <121937.rc670877058@nixpkgs.nixlore.dev>
In-Reply-To: <121937.rc654944167@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.rc654944167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r670877058
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    bash ./sample_head.sh -v --file README.md
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mv optparse.bash $out/bin/

@superherointj 

`optparse.bash` is meant to be sourced (as a "header file" of BASH functions) instead of being executed.

I put it inside `$out/bin` so that users can source it like

```BASH
source optparse.bash
```

instead of

```
source /nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-optparse-bash-0000-00-00/libexec/optparse.bash
```

Is there a cleaner approach of doing so?
