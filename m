From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Fri, 09 Feb 2024 17:57:33 +0000
Message-ID: <214195.rc1484641783@nixpkgs.nixlore.dev>
In-Reply-To: <214195.patch.de542f3d14ce@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.patch.de542f3d14ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1484641783
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    };
> +    i686-linux = {
> +      name = "i386";
> +      sha256 = "2292a6ed6c9b277e514ddbafb396e0e5a8ef8ca57ebd3236cf5ae29a52d2b5bc";
> +    };
> +  };
> +
> +  platform = supported.${stdenv.system} or (throw "unsupported platform ${stdenv.system}");

Maybe this should specify the target platform?

```suggestion
  platform = supported.${stdenv.targetPlatform.system} or (throw "unsupported platform ${stdenv.targetPlatform.system}");
```
