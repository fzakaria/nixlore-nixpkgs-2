From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waynergy: init at 0.0.13
Date: Tue, 18 Oct 2022 12:45:34 +0000
Message-ID: <196478.rc998160443@nixpkgs.nixlore.dev>
In-Reply-To: <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
References: <196478@nixpkgs.nixlore.dev> <196478.patch.b4cce939b66b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196478#discussion_r998160443
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/waynergy/default.nix b/pkgs/tools/wayland/waynergy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "waynergy";
> +  version = "0.0.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "r-c-f";
> +    repo = "waynergy";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-eTY7tktUmoTZO3w9uP1P8cIz0mmFiWm5YFGVAS6JwwE=";

You either do (preferred according to the NixOS Wiki):
```suggestion
    hash = "sha256-eTY7tktUmoTZO3w9uP1P8cIz0mmFiWm5YFGVAS6JwwE=";
```
Or use a base16/base32/base64 **unprefixed** sha256 with `sha256 = `.

See more at: https://nixos.wiki/wiki/Nix_Hash#Usage
