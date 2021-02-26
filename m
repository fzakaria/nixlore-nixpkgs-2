From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.21 -> 0.3.23
Date: Fri, 26 Feb 2021 18:41:08 +0000
Message-ID: <114482.rc583842393@nixpkgs.nixlore.dev>
In-Reply-To: <114482.patch.b012ecaae7a2@nixpkgs.nixlore.dev>
References: <114482@nixpkgs.nixlore.dev> <114482.patch.b012ecaae7a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114482#discussion_r583842393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -18,11 +18,26 @@ let
>      ln -s "${cfg.package.jack}/lib" "$out/lib/pipewire"
>    '';
>  
> +  prioritizeNativeProtocol = { "context.modules" = { "libpipewire-module-protocol-native" = { _priority = -100; _content = null; }; }; };
> +  sessionManagerInvocation = { "context.exec" = { "${cfg.sessionManagerExecutable}" = { args = "${lib.concatStringsSep " " cfg.sessionManagerArguments}"; }; }; };

```suggestion
  prioritizeNativeProtocol = {
    "context.modules" = {
      "libpipewire-module-protocol-native" = {
        _priority = -100; _content = null;
      };
    };
  };

  sessionManagerInvocation = {
    "context.exec" = {
      "${cfg.sessionManagerExecutable}" = {
        args = "${lib.concatStringsSep " " cfg.sessionManagerArguments}";
      };
    };
  };
```
