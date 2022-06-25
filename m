From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gam: init at 6.22
Date: Sat, 25 Jun 2022 00:19:48 +0000
Message-ID: <178893.rc906607435@nixpkgs.nixlore.dev>
In-Reply-To: <178893.patch.59990a614f9a@nixpkgs.nixlore.dev>
References: <178893@nixpkgs.nixlore.dev> <178893.patch.59990a614f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178893#discussion_r906607435
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  checkPhase = ''
> +    ${python3.interpreter} -m unittest discover --pattern "*_test.py" --buffer
> +  '';
> +
> +  meta = with lib; {
> +    description = "Command line management for Google Workspace";
> +    homepage = "https://github.com/GAM-team/GAM/wiki";
> +    license = licenses.gpl2;

This should be either `gpl2Only` or `gpl2Plus` according to [this](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206).
