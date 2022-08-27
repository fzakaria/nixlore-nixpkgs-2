From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/service/languagetool: init
Date: Sat, 27 Aug 2022 12:37:44 +0000
Message-ID: <187147.rc956577765@nixpkgs.nixlore.dev>
In-Reply-To: <187147.rc956293995@nixpkgs.nixlore.dev>
References: <187147@nixpkgs.nixlore.dev> <187147.rc956293995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187147#discussion_r956577765
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -0,0 +1,71 @@
> [...]
> +      '';
> +    };
> +
> +    settings = lib.mkOption {
> +      type = settingsFormat.type;
> +      default = {
> +        cacheSize = mkDefault 1000;
> +      };

Interesting. Modules are more intricate than they appear at first glance :-)

If I set
```
      type = types.submodule {
        freeformType = settingsFormat.type;
        
        options.cacheSize = mkOption {
          type = types.ints.unsigned;
          default = 1000;
          description = mdDoc "Number of sentences cached.";
        };
      };
```
it results in the error `jq: error (at /build/.attr-068668c42wmzphgng845sgchm055ia1dqjnakbxcqmdda96l0hnd:0): number (1000) cannot be matched, as it is not a string` because the `javaProperties` format returns an `attrsOf str`.

If I set the type to `types.str;` it works, but it's a little odd. Is there a nice way to cast numeric options to strings in this context?
