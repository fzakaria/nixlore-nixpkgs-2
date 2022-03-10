From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 10 Mar 2022 03:36:01 +0000
Message-ID: <163082.rc823315582@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r823315582
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/zeyple.nix b/nixos/modules/services/mail/zeyple.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +      [gpg]
> +      home = ${gpgHome}
> +
> +      [relay]
> +      host = localhost
> +      port = 10026
> +    '';

And these changes to go along with the new `settings` option:

```suggestion
    environment.etc."zeyple.conf".text = (pkgs.format.ini {}).generate "zeyple.conf" cfg.settings;

    services.zeyple.settings = {
      zeyple = mapAttrs (name: mkDefault) {
        log_file = "/var/log/zeyple.log";
        force_encrypt = true;
      };

      gpg = mapAttrs (name: mkDefault) {
        home = ${gpgHome}
      };

      relay = mapAttrs (name: mkDefault) {
        host = "localhost";
        port = 10026;
      };
    '';
```
