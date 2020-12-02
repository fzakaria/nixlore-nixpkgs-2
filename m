From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ytt: init at 0.30.0
Date: Wed, 02 Dec 2020 02:04:53 +0000
Message-ID: <105071.rc533846608@nixpkgs.nixlore.dev>
In-Reply-To: <105071.rc532103573@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev> <105071.rc532103573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071#discussion_r533846608
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ytt/default.nix b/pkgs/development/tools/ytt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "0v9wp15aj4r7wif8i897zwj3c6bg41b95kk7vi3a3bzin814qn6l";
> +  };
> +
> +  goPackagePath = "github.com/vmware-tanzu/carvel-ytt";
> +
> +  vendorSha256 = null;
> +
> +  # on v0.30.0 YAML marshalling tests fail without consequence for ytt itself

Yep, in fact their [developer documentation](https://github.com/vmware-tanzu/carvel-ytt/blob/develop/docs/dev.md) refers to a script which does just that. Since the script has other dependencies, I've pulled out the important line into a custom checkPhase.
