From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Wed, 05 Jun 2024 20:38:55 +0000
Message-ID: <210593.rc1628405213@nixpkgs.nixlore.dev>
In-Reply-To: <210593.patch.d40141c72740@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev> <210593.patch.d40141c72740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#discussion_r1628405213
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -225,6 +229,9 @@ in
>        --replace "/bin/bash" "${bash}/bin/bash"
>      rm -rf "$packed"
>  
> +      # this fixes "Node Debugger:Attach to process"
> +      substituteInPlace resources/app/extensions/ms-vscode.js-debug/src/extension.js --replace "/bin/ps" "${procps}/bin/ps"

```suggestion
    # this fixes "Node Debugger:Attach to process"
    substituteInPlace resources/app/extensions/ms-vscode.js-debug/src/extension.js \
      --replace-fail "/bin/ps" "${procps}/bin/ps"
```
