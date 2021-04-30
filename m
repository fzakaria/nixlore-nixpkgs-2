From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-vault: add wrapper and simple install check
Date: Fri, 30 Apr 2021 07:49:15 +0000
Message-ID: <121155.rc623684112@nixpkgs.nixlore.dev>
In-Reply-To: <121155.patch.2986382710ee@nixpkgs.nixlore.dev>
References: <121155@nixpkgs.nixlore.dev> <121155.patch.2986382710ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121155#discussion_r623684112
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/aws-vault/default.nix b/pkgs/tools/admin/aws-vault/default.nix
> @@ -32,6 +39,12 @@ buildGoModule rec {
>      -X main.Version=v${version}
>    '';
>  
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    $out/bin/aws-vault --version 2>&1 | grep ${version} > /dev/null

Does this test that `xdg-utils` is being found?

An even better version would be to add `PATH=/not/exist ` before the command to make sure it doesn't source anything from the PATH.
