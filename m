From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libnut: init at unstable-2020-11-06
Date: Sun, 18 Jun 2023 23:53:32 +0000
Message-ID: <194104.rc1233409803@nixpkgs.nixlore.dev>
In-Reply-To: <194104.patch.e01226be9ebb@nixpkgs.nixlore.dev>
References: <194104@nixpkgs.nixlore.dev> <194104.patch.e01226be9ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194104#discussion_r1233409803
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnut/default.nix b/pkgs/development/libraries/libnut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1wgl2mb9482c1j3yac0v2ilfjs7gb9mhw9kjnrmlj9kp0whm4l1j";
> +  };
> +
> +  sourceRoot = "${src.name}/src/trunk";
> +  patches = [ ./prefix.patch ];
> +  dontConfigure = true;
> +  makeFlags = [ "prefix=$(out)" ];
> +  installTargets = "install-libnut";

How about:

```suggestion
  installTargets = [
    "install-libnut"
    "install-nututils"
  ];
```
