From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mikutter: 4.0.0 -> 4.1.4
Date: Wed, 14 Apr 2021 21:14:51 +0000
Message-ID: <119454.rc613591696@nixpkgs.nixlore.dev>
In-Reply-To: <119454.patch.b31d9d27bc8e@nixpkgs.nixlore.dev>
References: <119454@nixpkgs.nixlore.dev> <119454.patch.b31d9d27bc8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119454#discussion_r613591696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
> @@ -1,82 +1,109 @@
> [...]
>      substituteInPlace $out/bin/mikutter \
> -      --replace "$out/bin/.mikutter-wrapped" "$out/mikutter.rb"
> +      --replace "$out/bin/.mikutter-wrapped" "$out/opt/mikutter/mikutter.rb"
>    '';
> 
> +  passthru.updateScript = import ./update.nix {
> +    inherit lib pname version writers bundix bundler common-updater-scripts curl
> +      jq;

```suggestion
    inherit lib pname version writers bundix bundler common-updater-scripts curl jq;
```
