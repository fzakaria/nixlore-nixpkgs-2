From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flannel: 0.13.0 -> 0.15.1
Date: Sun, 12 Dec 2021 02:06:08 +0000
Message-ID: <149437.rc767213193@nixpkgs.nixlore.dev>
In-Reply-To: <149437.patch.d3a2341da0c3@nixpkgs.nixlore.dev>
References: <149437@nixpkgs.nixlore.dev> <149437.patch.d3a2341da0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149437#discussion_r767213193
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/flannel/default.nix b/pkgs/tools/networking/flannel/default.nix
> @@ -1,26 +1,31 @@
> [...]
>    };
>  
> +  ldflags = [ "-X github.com/flannel-io/flannel/version.Version=${rev}" ];
> +
> +  # TestRouteCache/TestV6RouteCache fail with "Failed to create newns: operation not permitted"
> +  doCheck = false;
> +
>    meta = {

`flannel` also has a separate nixos test.

```suggestion
  doCheck = false;

  passthru.tests = { inherit (nixosTests) flannel; };

  meta = {
```
