From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 02 Apr 2021 18:54:20 +0000
Message-ID: <112477.rc606373085@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606373085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,109 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    # windows file
> +    # does not exist in special cases, i.e. elixir-ls
> +    if [ -e "$out/bin/${pname}" ]; then
> +      rm -f "$out/bin/${pname}.bat"

```suggestion
      rm "$out/bin/${pname}.bat"
```

or can it be absent? Then we can remove that if entirely.
