From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkdisplayinfo: init at 0.1
Date: Tue, 24 May 2022 17:56:56 +0000
Message-ID: <173947.rc880803051@nixpkgs.nixlore.dev>
In-Reply-To: <173947.rc880783014@nixpkgs.nixlore.dev>
References: <173947@nixpkgs.nixlore.dev> <173947.rc880783014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173947#discussion_r880803051
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkdisplayinfo/default.nix b/pkgs/tools/graphics/vkdisplayinfo/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  postInstall = ''
> +    install vkdisplayinfo -D -t $out/bin
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +    set +o pipefail

It's -o by default so this was needed, but it's leaving it unset. I've changed this not to leave it unset instead.
