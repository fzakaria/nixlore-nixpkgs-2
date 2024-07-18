From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Thu, 18 Jul 2024 19:48:52 +0000
Message-ID: <221628.rc1683399604@nixpkgs.nixlore.dev>
In-Reply-To: <221628.rc1176204087@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.rc1176204087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1683399604
X-GitHub-Login: jonboh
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

@rhysmdnz any pointer on how you debugged this network issue? 
I'm trying to use the service but I'm getting `(Code:2604) Network infrastructure failure.` I've tried building and using `intune-portal` in the version in which it was initialized but no luck.
