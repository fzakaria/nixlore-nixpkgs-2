From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: init at 1.14.0
Date: Mon, 17 Apr 2023 14:58:21 +0000
Message-ID: <226298.rc1168855937@nixpkgs.nixlore.dev>
In-Reply-To: <226298.patch.2f81686ec826@nixpkgs.nixlore.dev>
References: <226298@nixpkgs.nixlore.dev> <226298.patch.2f81686ec826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226298#discussion_r1168855937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/router/default.nix b/pkgs/servers/http/router/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  buildInputs = [
> +    elfutils
> +  ];
> +
> +  # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
> +  # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
> +  RUSTY_V8_ARCHIVE = librusty_v8;

```suggestion
  RUSTY_V8_ARCHIVE = callPackage ./librusty_v8.nix { };
```
