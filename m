From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Fri, 20 May 2022 21:52:42 +0000
Message-ID: <173613.rc878565244@nixpkgs.nixlore.dev>
In-Reply-To: <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r878565244
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -1,30 +1,42 @@
> [...]
>  
> -  src = fetchFromGitHub {
> +  src = fetchzip {
> +    stripRoot = false;
> +    url = "https://broth.itch.ovh/${pname}/linux-amd64/${version}/archive/default#.zip";
> +    sha256 = "sha256-ejfS+sqhacW2h8u96W4fout3V8xrBs0SrW5w/7X83m4=";
> +  };
> +  icons = fetchFromGitHub {

```suggestion
  icons = let sparseCheckout = "release/images/itch-icons";in fetchFromGitHub {
```
