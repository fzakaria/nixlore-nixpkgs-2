From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Fri, 13 Jan 2023 12:43:36 +0000
Message-ID: <209325.rc1069392896@nixpkgs.nixlore.dev>
In-Reply-To: <209325.r1247568821@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.r1247568821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1069392896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/uptime-kuma.nix b/nixos/tests/uptime-kuma.nix
> @@ -1,10 +1,8 @@
>  import ./make-test-python.nix ({ lib, ... }:
>  
> -with lib;
> -
>  {
>    name = "uptime-kuma";
> -  meta.maintainers = with maintainers; [ julienmalka ];
> +  meta.maintainers = [ lib.maintainers.julienmalka ];

```suggestion
  meta.maintainers = with lib.maintainers; [ julienmalka ];
```
When there are multiple maintainers we would end up with code duplication.
I don't see a reason why a meta.maintainers with only one entry should be differently formatted then one with multiple, hence I am suggesting to make it ready for multiple maintainers and don't suggest code duplication.
