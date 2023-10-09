From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom-allusive: init for 0.3.1
Date: Mon, 09 Oct 2023 04:51:20 +0000
Message-ID: <258711.rc1349859261@nixpkgs.nixlore.dev>
In-Reply-To: <258711.patch.0b55e764ad79@nixpkgs.nixlore.dev>
References: <258711@nixpkgs.nixlore.dev> <258711.patch.0b55e764ad79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258711#discussion_r1349859261
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-allusive.nix b/pkgs/applications/window-managers/picom/picom-allusive.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "picom-allusive";
> +    rev = version;
> +    hash = "sha256-lk4Ll0mi9h3BAqwgOzFQw4WYKnSW9XTl3PjoK2E4WKg=";
> +  };
> +
> +  postInstall = ''
> +    chmod +x $out/bin/picom-trans
> +  '' + oldAttrs.postInstall;

To prevent `postInstall` being removed from the overridden package breaking the eval:

```suggestion
  '' + (lib.optionalString (oldAttrs ? postInstall) oldAttrs.postInstall);
```

I would usually prefer/use a set-pattern argument (`{ postInstall ? "", ... }: {/*...*/}`) for this purpose, but `rec` is wrecking (heh) the scope here, meaning `postInstall` would infrec on the attrset's own `postInstall`.

(Otherwise all good from my perspective)
