From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] one-password-cli: init at 1.8.0
Date: Mon, 22 Mar 2021 14:44:12 +0000
Message-ID: <117234.rc598779724@nixpkgs.nixlore.dev>
In-Reply-To: <117234.patch.f7febb54f35f@nixpkgs.nixlore.dev>
References: <117234@nixpkgs.nixlore.dev> <117234.patch.f7febb54f35f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117234#discussion_r598779724
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/one-password-cli/default.nix b/pkgs/tools/security/one-password-cli/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    mkdir -p $out/bin
> +    cp $src/op $out/bin/op
> +  '';
> +
> +  meta = with lib; {
> +    description = "1Password command line tool";
> +    homepage = "https://1password.com/downloads/command-line/";
> +    license = licenses.mit;

Then please change the derivation to actually build the software. Currently you are downloading and installing precompiled binaries and therefore this should be unfree.
