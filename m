From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: init at 202202
Date: Mon, 06 Jun 2022 04:36:13 +0000
Message-ID: <176312.rc889815943@nixpkgs.nixlore.dev>
In-Reply-To: <176312.rc889756987@nixpkgs.nixlore.dev>
References: <176312@nixpkgs.nixlore.dev> <176312.rc889756987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176312#discussion_r889815943
X-GitHub-Login: LunNova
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

Oh no, this evaluates but doesn't actually work. :(

With placeholder:
```
$ nix eval --raw .#edk2-uefi-shell.efi -L
/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/shell.efi⏎  
```

With `finalAttrs.finalPackage`:
```
$ nix eval --raw .#edk2-uefi-shell.efi -L
/nix/store/rcm0l534pppvp0b1n31ymflsab2wdk4d-edk2-uefi-shell-202202/shell.efi
```
