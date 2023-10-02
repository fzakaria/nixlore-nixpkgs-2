From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Mon, 02 Oct 2023 07:04:20 +0000
Message-ID: <221628.rc1342338004@nixpkgs.nixlore.dev>
In-Reply-To: <221628.rc1176204087@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.rc1176204087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1342338004
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/intune-portal/default.nix b/pkgs/applications/misc/intune-portal/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +      --replace \
> +        ExecStart=/opt/microsoft/intune/bin/intune-agent \
> +        ExecStart=$out/bin/intune-agent
> +
> +    runHook postInstall
> +  '';
> +
> +  dontPatchELF = true;

I'm yet to figure out why. But when enabled the produced binaries network connections don't work properly.
