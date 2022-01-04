From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 20:26:39 +0000
Message-ID: <153211.rc778366568@nixpkgs.nixlore.dev>
In-Reply-To: <153211.patch.fbd038eca247@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.patch.fbd038eca247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778366568
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -18,6 +18,9 @@
>      in
>      {
>        lib = lib.extend (final: prev: {
> +
> +        nixos = import ./nixos/lib { inherit final; };

should this be?
```suggestion
        nixos = import ./nixos/lib { lib = final; };
```
