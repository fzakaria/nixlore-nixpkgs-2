From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Fri, 03 Jun 2022 12:16:58 +0000
Message-ID: <173613.rc888889441@nixpkgs.nixlore.dev>
In-Reply-To: <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r888889441
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -1,30 +1,54 @@
> [...]
> +  itch-setup = fetchzip {
> +    stripRoot = false;
> +    url = "https://broth.itch.ovh/itch-setup/linux-amd64/1.26.0/itch-setup.zip";
> +    sha256 = "sha256-5MP6X33Jfu97o5R1n6Og64Bv4ZMxVM0A8lXeQug+bNA=";
> +  };
> +  icons = let sparseCheckout = "/release/images/itch-icons"; in
> +    fetchFromGitHub
> +      {

```suggestion
  icons = let sparseCheckout = "/release/images/itch-icons"; in
    fetchFromGitHub {
```
