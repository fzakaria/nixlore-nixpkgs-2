From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.checkly: init at 0.7.1
Date: Sun, 21 Mar 2021 02:50:40 +0000
Message-ID: <107147.rc598211292@nixpkgs.nixlore.dev>
In-Reply-To: <107147.patch.32ea1158f283@nixpkgs.nixlore.dev>
References: <107147@nixpkgs.nixlore.dev> <107147.patch.32ea1158f283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107147#discussion_r598211292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix b/pkgs/applications/networking/cluster/terraform-providers/checkly/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1wv7zdzzg8cjcz5h8vvnaznnbp8r7kbdc9hj10s8dmnmqkf9rf83";
> +  };
> +
> +  vendorSha256 = "1k4rpin0ijs31hlfcrgyz97yll89ff6lbnkkscyfiw61xcsz6mhm";
> +
> +  postInstall = "mv $out/bin/terraform-provider-checkly{,_v${version}}";

```suggestion
  postInstall = ''
    mv $out/bin/terraform-provider-checkly{,_v${version}}
  '';
```
