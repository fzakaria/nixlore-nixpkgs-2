From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: remove supported, replace with flakeExposed
Date: Mon, 23 May 2022 13:09:35 +0000
Message-ID: <168316.rc879437697@nixpkgs.nixlore.dev>
In-Reply-To: <168316.patch.168b92643562@nixpkgs.nixlore.dev>
References: <168316@nixpkgs.nixlore.dev> <168316.patch.168b92643562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168316#discussion_r879437697
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -8,7 +8,16 @@ rec {
> [...]
> +     for. All systems listed here must be supported by nixpkgs as `localSystem`.
> +
> +     **Warning**: This attribute is considered experimental and is subject to change.
> +  */
> +  flakeExposed = import ./flake-systems.nix { };
> +
> +  # TODO(@sternenseemann): remove before 21.11
> +  supported = throw "Use lib.systems.flakeExposed instead of lib.supported.hydra, as lib.supported has been removed";

```suggestion
  supported = throw "2022-05-25: Use lib.systems.flakeExposed instead of lib.systems.supported.hydra, as lib.systems.supported has been removed";
```
