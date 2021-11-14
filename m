From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stargate: init at 21.11.5
Date: Sun, 14 Nov 2021 20:03:45 +0000
Message-ID: <145153.rc748901495@nixpkgs.nixlore.dev>
In-Reply-To: <145153.patch.27e9a5e6958c@nixpkgs.nixlore.dev>
References: <145153@nixpkgs.nixlore.dev> <145153.patch.27e9a5e6958c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145153#discussion_r748901495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/stargate/default.nix b/pkgs/applications/audio/stargate/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +  doCheck = true;
> +
> +  preCheck = ''
> +  # Fix Permission denied: /homeless-shelter
> +  # https://github.com/NixOS/nixpkgs/issues/12591
> +  mkdir --parents check-phase
> +  export HOME=$(pwd)/check-phase

```suggestion
  mkdir -p check-phase
  export HOME=$PWD/check-phase
```
I would do it like this but not important as well.
