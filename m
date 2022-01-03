From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Mon, 03 Jan 2022 12:45:06 +0000
Message-ID: <140669.rc777455124@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.2c2b642cb33b@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.2c2b642cb33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r777455124
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix b/pkgs/tools/virtualization/nixos-nspawn/eval-container.nix
> @@ -0,0 +1,79 @@
> [...]
> +  module = import (nixpkgs + "/nixos/modules/virtualisation/containers-next");
> +  neededOptions = (module {
> +    pkgs = null;
> +    config = null;
> +    lib = import (nixpkgs + "/lib");
> +  }).options.nixos.containers;
> +
> +  dummy = (import (nixpkgs + "/lib")).evalModules {

Why the explicit `import (nixpkgs + "/lib")` here when the `lib` variable is defined on line 4?
