From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: init at 202202
Date: Mon, 06 Jun 2022 00:22:32 +0000
Message-ID: <176312.rc889756987@nixpkgs.nixlore.dev>
In-Reply-To: <176312.patch.3df300574d42@nixpkgs.nixlore.dev>
References: <176312@nixpkgs.nixlore.dev> <176312.patch.3df300574d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176312#discussion_r889756987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edk2-uefi-shell/default.nix b/pkgs/tools/misc/edk2-uefi-shell/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # GUID hardcoded to match ShellPkg.dsc
> +  installPhase = ''
> +    runHook preInstall
> +    install -D -m0644 Build/Shell/RELEASE*/*/Shell_EA4BB293-2D7F-4456-A681-1F22F42CD0BC.efi $out/shell.efi
> +    runHook postInstall
> +  '';
> +
> +  passthru.efi = "${finalAttrs.finalPackage}/shell.efi";

```suggestion
  passthru.efi = "${placeholder "out"}/shell.efi";
```
That should remove the need to the more expensive finalAttrs.
