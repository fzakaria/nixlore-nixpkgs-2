From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-ssh: fix Node not patching automatically
Date: Tue, 08 Nov 2022 10:53:26 +0000
Message-ID: <192679.rc1016461113@nixpkgs.nixlore.dev>
In-Reply-To: <192679.patch.1addcfec0404@nixpkgs.nixlore.dev>
References: <192679@nixpkgs.nixlore.dev> <192679.patch.1addcfec0404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192679#discussion_r1016461113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix b/pkgs/applications/editors/vscode/extensions/remote-ssh/default.nix
> @@ -9,29 +9,68 @@
> [...]
> +        nodeVersion=$($nodePath -v)
> +        echo "Local Node Version: $nodeVersion"
> +      fi
> +
> +      if [ "\''${nodeVersion:1:2}" == "${nodeVersion}" ]; then
> +        echo PATCH: replacing $f with $nodePath
> +        rm $f
> +        ln -s $nodePath $f

```suggestion
        ln -fs $nodePath $f
```
