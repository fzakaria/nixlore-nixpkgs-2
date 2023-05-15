From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add Nixpkgs invocation helper modules
Date: Mon, 15 May 2023 13:48:08 +0000
Message-ID: <231940.rc1193868912@nixpkgs.nixlore.dev>
In-Reply-To: <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
References: <231940@nixpkgs.nixlore.dev> <231940.patch.740953402c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231940#discussion_r1193868912
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/module/tests.nix b/pkgs/top-level/module/tests.nix
> @@ -0,0 +1,115 @@
> [...]
> +    # if an option is added without considering this. If the new option is a new
> +    # addition to the unique key, it should be added to allInputsSet.
> +    assert shouldBe
> +      (builtins.removeAttrs (noValues optimizedAllOpts.options) [
> +        # All options that do not directly affect the construction of pkgs.
> +        # If a new option's effect is implemented by setting one of the options
> +        # already in `inputsSet`, it does not need to be listed here.
> +        "pkgs" "_optimize" "_module"

```suggestion

        # Defined by us
        "pkgs" "_optimize"
        
        # From the module system itself
        "_module"
```
