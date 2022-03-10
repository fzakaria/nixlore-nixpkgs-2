From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 10 Mar 2022 03:31:31 +0000
Message-ID: <163082.rc823310938@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r823310938
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/zeyple.nix b/nixos/modules/services/mail/zeyple.nix
> @@ -0,0 +1,91 @@
> [...]
> +      description = "Path of the log file.";
> +    };
> +
> +    forceEncrypt = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = "Whether to abort sending mail if no keys are found.";
> +    };

In my opinion it might be worth replacing with a single `settings` option...
```suggestion
    settings = mkOption {
      type = (pkgs.formats.ini {}).type;
      default = { };
      description = ''
        Zeyple configuration. refer to
        <link xlink:href="https://github.com/infertux/zeyple/blob/master/zeyple/zeyple.conf.example"/>
        for details on supported values.
      '';
    };

    forceEncrypt = mkOption {
      type = types.bool;
      default = true;
      description = "Whether to abort sending mail if no keys are found.";
    };
```
