From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Wed, 22 Nov 2023 19:15:03 +0000
Message-ID: <221628.rc1402600249@nixpkgs.nixlore.dev>
In-Reply-To: <221628.patch.295a32a6b18d@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev> <221628.patch.295a32a6b18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1402600249
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      --add-flags "-classpath $classpath" \
> +      --add-flags "com.microsoft.identity.broker.service.DeviceBrokerService" \
> +      --add-flags "save"
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    substituteInPlace $out/lib/systemd/system/microsoft-identity-device-broker.service \

Since ba1efa71 `substituteInPlace` can be used on many files at once
