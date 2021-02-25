From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Thu, 25 Feb 2021 21:14:18 +0000
Message-ID: <100433.rc583203132@nixpkgs.nixlore.dev>
In-Reply-To: <100433.patch.336ef2de9919@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev> <100433.patch.336ef2de9919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#discussion_r583203132
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-names.nix b/nixos/tests/containers-names.nix
> @@ -0,0 +1,37 @@
> +import ./make-test-python.nix ({ pkgs, ...} : {
> +  name = "containers-names";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ patryk27 ];
> +  };

```suggestion
import ./make-test-python.nix ({ pkgs, lib,  ...} : {
  name = "containers-names";
  meta = {
    maintainers = with lib.maintainers; [ patryk27 ];
  };
```

Don't use pkgs.lib, but `lib` directly.
