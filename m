From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Tue, 12 Sep 2023 22:18:59 +0000
Message-ID: <254772.rc1323661570@nixpkgs.nixlore.dev>
In-Reply-To: <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1323661570
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix b/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
> @@ -0,0 +1,378 @@
> [...]
> +    , optional ? [ ]
> +    , warnings ? [ ]
> +    ,
> +    }: {
> +      inherit name requires requiresUnpackaged optional;
> +      warnings =
> +        let
> +          warn = dep: ''`${dep}` has not been packaged for Nix yet; plugin "${name}" will likely not work as a result.'';

Not sure about "packaged for Nix". Maybe you mean "packaged with Nix", or "packaged in Nixpkgs". But I wouldn't say that we package "for" Nix.

Also, stating that this hasn't been done is quite bold. Instead of asserting that it hasn't been done, how about saying that you don't know that it has been done?

```suggestion
          warn = dep: ''`${dep}` is not known to be contained in Nixpkgs. Plugin "${name}" will likely not work as a result.'';
```
