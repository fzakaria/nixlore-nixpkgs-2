From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Tue, 12 Sep 2023 22:20:37 +0000
Message-ID: <254772.rc1323662494@nixpkgs.nixlore.dev>
In-Reply-To: <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1323662494
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix b/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
> @@ -0,0 +1,378 @@
> [...]
> +  {
> +    name = "blugon";
> +    requires = [ blugon ];
> +  }
> +  {
> +    name = "brightness";
> +    optional = [ brightnessctl light xbacklight ];
> +    warnings = [ "If you cannot let this plugin query the system ACPI interface (i.e. the plugin option `use_acpi` is set to `False`, then you need at least one of the optional dependencies." ];

 * The "I" in "ACPI" stands for "interface", so I suggest to remove "interface".
 * Instead of "let" I suggest "allow" which is a little more explicit and less colloquial.
 * You forgot to close a parenthesis, but I suggest to drop the parenthesis anyway.

```suggestion
    warnings = [ "If you do not allow this plugin to query the system's ACPI, i.e. the plugin option `use_acpi` is set to `False`, then you need at least one of the optional dependencies." ];
```
