From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Fri, 03 Jun 2022 12:19:00 +0000
Message-ID: <173613.rc888890877@nixpkgs.nixlore.dev>
In-Reply-To: <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev> <173613.patch.deabb657a28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#discussion_r888890877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/itch/default.nix b/pkgs/games/itch/default.nix
> @@ -1,30 +1,54 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "itchio";
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-Pi3l3uK4kr+N3p7fGQuqckYIzycRqJHDVX00reoSbp4=";
> +  src = fetchzip {
> +    stripRoot = false;
> +    url = "https://broth.itch.ovh/${pname}/linux-amd64/${version}/itch.zip";

```suggestion
    url = "https://broth.itch.ovh/itch/linux-amd64/${version}/itch.zip";
    stripRoot = false;
```
