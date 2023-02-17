From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Fri, 17 Feb 2023 15:01:59 +0000
Message-ID: <184586.rc1109935728@nixpkgs.nixlore.dev>
In-Reply-To: <184586@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1109935728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/sftpgo/default.nix b/pkgs/servers/web-apps/sftpgo/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-A4+YmChUPn+6P0rBuzYcABXyjXRZWY5KS1YcFZHCrYo=";
> +  };
> +
> +  vendorSha256 = "sha256-kwluXCkbclrfRsrdqSxb5+TCBpVPZmDmrbpzR+yuQdQ=";
> +  subPackages = [ "." ];
> +
> +  postInstall = ''
> +    cp -r ./{openapi,static,templates} $out/

We shouldn't put those at ``/``. Maybe $out/share/sftpgo/* would be a better place?
