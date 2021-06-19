From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: DN42 root certificate
Date: Sat, 19 Jun 2021 01:26:28 +0000
Message-ID: <117530.c864336779@nixpkgs.nixlore.dev>
In-Reply-To: <117530@nixpkgs.nixlore.dev>
References: <117530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117530#issuecomment-864336779
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urgh, made a mistake, `config.` should be added in front of `security.pki.certificateFiles`, e.g. `config.security.pki.certificateFiles`, otherwise it results in an error:
error: Module `:anon-1141` has an unsupported attribute `security`. This is caused by introducing a top-level `config` or `options` attribute. Add configuration attributes immediately on the top level instead, or move all of them (namely: security) into the explicit `config` attribute.
and `options.` after `config.` should be removed.
```nix
{
  description = "dn42 root certificates for *.dn42 and 172.22.0.0/15";
  outputs = { self }: {
    nixosModule = { config, lib, ... }: {
      options.security.pki.dn42.enable =
        lib.mkEnableOption "dn42 root certificates";

      config.security.pki.certificateFiles =
        lib.mkIf config.security.pki.dn42.enable [ ./dn42.crt ];
    };
  };
}
```
