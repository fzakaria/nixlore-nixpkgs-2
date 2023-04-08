From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sweet-nova: init at unstable-2023-04-02
Date: Sat, 08 Apr 2023 16:46:07 +0000
Message-ID: <225161.rc1161133131@nixpkgs.nixlore.dev>
In-Reply-To: <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev> <225161.patch.6a8865ef3ea7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161#discussion_r1161133131
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sweet-nova/default.nix b/pkgs/data/themes/sweet-nova/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mv cursors icons
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -d $out/share
> +    cp -r Kvantum aurorae color-schemes icons konsole plasma sddm $out/share

Usually `share` is populated by the name of application.
It avoids clashing when the directories have the same name but come from different packages.

```suggestion
    install -d $out/share/sweet-nova/
    cp -r Kvantum aurorae color-schemes icons konsole plasma sddm $out/share/sweet-nova/
```
