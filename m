From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smb3-foundry: init at 1.2
Date: Mon, 17 Jul 2023 20:54:01 +0000
Message-ID: <244023.rc1265893131@nixpkgs.nixlore.dev>
In-Reply-To: <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
References: <244023@nixpkgs.nixlore.dev> <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244023#discussion_r1265893131
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smb3-foundry/default.nix b/pkgs/applications/misc/smb3-foundry/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/smb3-scribe \
> +          --add-flags "$out/app/smb3-scribe.py"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mchlnix/SMB3-Foundry";
> +    description = "A modern Super Mario Bros. 3 Level Editor";
> +    changelog = "https://github.com/mchlnix/SMB3-Foundry/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/mchlnix/SMB3-Foundry/releases/tag/${finalAttrs.version}";
```
