From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-camo: init
Date: Wed, 31 Aug 2022 01:55:27 +0000
Message-ID: <179034.rc959070866@nixpkgs.nixlore.dev>
In-Reply-To: <179034.rc950690959@nixpkgs.nixlore.dev>
References: <179034@nixpkgs.nixlore.dev> <179034.rc950690959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179034#discussion_r959070866
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-camo.nix b/nixos/modules/services/networking/go-camo.nix
> @@ -0,0 +1,62 @@
> [...]
> +    };
> +    sslCert = mkOption {
> +      type = types.nullOr types.path;
> +      default = null;
> +      description = "Path to TLS certificate";
> +      apply = v: optionalString (v != null) "--ssl-cert=${v}";
> +    };
> +    key = mkOption {

If you want full bonus points you could use [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH), the safe alternative to `EnvironmentFile`. Something *like* this:

```
systemd.services.go-camo = {
  script = ''
    env GOCAME_HMAC=''${CREDENTIALS_DIRECTORY}/key.file ${pkgs.go-camo}/bin/go-camo --options --here
  '';
  serviceConfig = {
    LoadCredential = "key.file:${cfg.keyFile}";
  };
};
```

I probably shouldn't review PRs when I'm this tired... @SuperSandro2000 - the above makes sense, right?
