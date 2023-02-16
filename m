From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd-dispatcher: init at 2.2.4
Date: Thu, 16 Feb 2023 17:30:39 +0000
Message-ID: <216618.rc1108807998@nixpkgs.nixlore.dev>
In-Reply-To: <216618.patch.cbc457222834@nixpkgs.nixlore.dev>
References: <216618@nixpkgs.nixlore.dev> <216618.patch.cbc457222834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216618#discussion_r1108807998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkd-dispatcher/default.nix b/pkgs/tools/networking/networkd-dispatcher/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    install -D networkd-dispatcher.8 -t $out/share/man/man8/
> +    runHook postInstall
> +  '';
> +
> +  doCheck = true;
> +
> +  checkPhase = ''
> +    pytest tests

Please use pytestCheckHook
