From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/go-camo: init
Date: Tue, 30 Aug 2022 12:50:00 +0000
Message-ID: <179034.rc958438222@nixpkgs.nixlore.dev>
In-Reply-To: <179034.rc950690959@nixpkgs.nixlore.dev>
References: <179034@nixpkgs.nixlore.dev> <179034.rc950690959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179034#discussion_r958438222
X-GitHub-Login: viraptor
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

I'm struggling with this one. I can easily provide the key from the string or file this way:
```
mkMerge [
  ...
    EnvironmentFile = "/etc/go-camo.key";
  ...
  (mkIf (cfg.key != null) { environment.etc."go-camo.key".text = ("GOCAMO_HMAC=" + cfg.key); })
  (mkIf (cfg.keyFile != null) { environment.etc."go-camo.key".source = cfg.keyFile); })
]
```
But I don't know how to nicely prepend the "GOCAMO_HMAC=" to the file source. I can't do that in the `ExecStartPre` either since the `EnvironmentFile` is loaded before that's executed.
I could force it through another one-shot service that go-camo depends on, but... that sounds stupid.
Any suggestions?
