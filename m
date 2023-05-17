From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okta-aws-cli: init at version 1.0.1
Date: Wed, 17 May 2023 17:32:40 +0000
Message-ID: <232097.rc1196854404@nixpkgs.nixlore.dev>
In-Reply-To: <232097.patch.5439fa8e4400@nixpkgs.nixlore.dev>
References: <232097@nixpkgs.nixlore.dev> <232097.patch.5439fa8e4400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232097#discussion_r1196854404
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/okta-aws-cli/default.nix b/pkgs/tools/admin/okta-aws-cli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "1qlc04fydcqnifbhrzdw63wq3ndzsyzp4s1bdvfhvizbhdi03mpp";
> +  };
> +
> +  vendorSha256 = "1gzaadpf9zrci7yv88f434mvc7gralb7dj6wl6r4vsv3qk291680";
> +
> +  doCheck = false;
> +
> +  ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];

I don't think this is working properly

```
 ./result/bin/okta-aws-cli --version
okta-aws-cli version 1.0.0
```

It's supposed to be 1.0.1.

It looks like upstream they have this configured in an [internal package as a const](https://github.com/okta/okta-aws-cli/blob/08b67cda2363c824c6a10ab9665f6844714cddda/internal/config/config.go#L35) which means we can't change it from the build process. I recommend you file a PR upstream to change this to a variable and update the package in nixpkgs at a later time. I can guide you privately on how to do that if you're unfamiliar with Go.

```suggestion
  ldflags = [ "-s" "-w" ];
```
