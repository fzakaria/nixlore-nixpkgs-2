From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smb3-foundry: init at 1.2
Date: Mon, 17 Jul 2023 20:50:25 +0000
Message-ID: <244023.rc1265890174@nixpkgs.nixlore.dev>
In-Reply-To: <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
References: <244023@nixpkgs.nixlore.dev> <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244023#discussion_r1265890174
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smb3-foundry/default.nix b/pkgs/applications/misc/smb3-foundry/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    cp -R smb3parse foundry scribe data doc smb3-foundry.py smb3-scribe.py $out/app
> +    echo "${version}" > $out/app/VERSION
> +
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/smb3-foundry \
> +          --add-flags "$out/app/smb3-foundry.py"
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/smb3-scribe \
> +          --add-flags "$out/app/smb3-scribe.py"
> +  '';

```suggestion

    runHook postInstall
  '';
```
