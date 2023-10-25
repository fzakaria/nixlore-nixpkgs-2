From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Wed, 25 Oct 2023 13:30:33 +0000
Message-ID: <231951.rc1371767721@nixpkgs.nixlore.dev>
In-Reply-To: <231951.patch.42cd251787b6@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev> <231951.patch.42cd251787b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1371767721
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -297,6 +297,19 @@ rec {
> [...]
>  
> +  #
> +  # UEFI
> +  #
> +
> +  # FIXME: this system double data may be disputed.
> +  x86_64-pc-windows-msvc = {
> +    config = "x86_64-pc-windows-msvc";

```suggestion
  x86_64-unknown-windows-msvc = {
    config = "x86_64-unknown-windows-msvc";
```
We don't use `pc` usually, it doesn't add any actionable information so good to just normalize to `unknown` for a smaller state space.
