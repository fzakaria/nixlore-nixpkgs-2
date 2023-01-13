From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:41:43 +0000
Message-ID: <209325.rc1069390392@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069390392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/yabar.nix b/nixos/tests/yabar.nix
> @@ -1,12 +1,8 @@
> [...]
> -with lib;
> -
>  {
>    name = "yabar";
> -  meta = with pkgs.lib.maintainers; {
> -    maintainers = [ ];
> -  };
> +  meta.maintainers = [ ];

```suggestion
  meta.maintainers = with lib.maintainers; [ ];
```

Yes, this is technically unused but it is often kept to show that there is no maintainer. It would be fine for me to remove those to make it easier for tooling to handle this.

Also pkgs.lib should not be used when we can easily get a lib input.
