From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 18:09:04 +0000
Message-ID: <172320.rc869543251@nixpkgs.nixlore.dev>
In-Reply-To: <172320.rc869529919@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev> <172320.rc869529919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#discussion_r869543251
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -98,7 +98,13 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  nativeBuildInputs = [ autoPatchelfHook maven makeWrapper wrapGAppsHook jdk ];
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    maven
> +    makeWrapper
> +    (wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })

makeBinaryWrapper is also a setup hook, i.e. a Bash script that defines functions. Functions aren't scoped in Bash, so we would need to do something like

```bash
wrapGApp() (
    local program="$1"
    shift 1
    source @makeWrapper@
    wrapProgram "$program" "${gappsWrapperArgs[@]}" "$@"
)
```

in order not to expose the functions to the global scope. Maybe it could work.
