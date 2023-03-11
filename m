From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: add more options to NixOS module and expose unwrapped package
Date: Sat, 11 Mar 2023 02:57:54 +0000
Message-ID: <220450.rc1133016727@nixpkgs.nixlore.dev>
In-Reply-To: <220450.patch.1addf91b0b24@nixpkgs.nixlore.dev>
References: <220450@nixpkgs.nixlore.dev> <220450.patch.1addf91b0b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220450#discussion_r1133016727
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/wrapper.nix b/pkgs/applications/window-managers/qtile/wrapper.nix
> @@ -0,0 +1,9 @@
> +{ python3, qtile-unwrapped }:
> +(python3.withPackages (_: [ qtile-unwrapped ])).overrideAttrs (_: {
> +  # otherwise will be exported as "env", this restores `nix search` behavior
> +  name = "${qtile-unwrapped.pname}-${qtile-unwrapped.version}";
> +  # export underlying qtile package
> +  passthru = { inherit qtile-unwrapped; };

```suggestion
  passthru = { unwrapped = qtile-unwrapped; };
```

Just in case someone depended on `qtile.unwrapped` existing rather than `qtile.qtile-unwrapped`, it might be best to avoid changing this name here
