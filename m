From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: init at 1.5.3
Date: Tue, 22 Sep 2020 09:27:04 +0000
Message-ID: <91250.rc492595568@nixpkgs.nixlore.dev>
In-Reply-To: <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
References: <91250@nixpkgs.nixlore.dev> <91250.patch.1f7e5e02703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91250#discussion_r492595568
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    '';
> +
> +    dontStrip = true;
> +    dontPatchELF = true;
> +  };
> +
> +in vscode-utils.buildVscodeExtension {
> +  inherit name;

Include the version in `name`. Also include the `version` attribute in the derivation to make it easy to extract the version when generating `package.json`.

```suggestion
  inherit version;
  name = "${name}-${version}";
```
