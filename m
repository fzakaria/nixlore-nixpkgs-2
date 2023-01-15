From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme.defaults.dnsProvider is not actually used as a default
Date: Sun, 15 Jan 2023 02:22:50 +0000
Message-ID: <210807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210807
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've set `acme.defaults.dnsProvider = "cloudflare";`, however my certs don't seem to inherit this particular default and continue to use http validation.


### Steps To Reproduce
Minimal repro (I know this isn't a complete config, but its enough to demonstrate the lack of inheritance):

flake.nix
```nix
{
  outputs = { self, nixpkgs }: {
    nixosConfigurations.test = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ ... }: {
          security.acme.defaults.email = "default@example.com";
          security.acme.defaults.dnsProvider = "cloudflare";
          security.acme.defaults.credentialsFile = "/var/run/secrets/cloudflare";

          services.nginx.enable = true;
          services.nginx.virtualHosts."example.com" = {
            enableACME = true;
          };
        })
      ];
    };
  };
}
```

nix repl session:

```
nix repl --extra-experimental-features 'flakes repl-flake' .
nix-repl> nixosConfigurations.test.config.security.acme.defaults.dnsProvider
"cloudflare"

nix-repl> nixosConfigurations.test.config.security.acme.certs."example.com".dnsProvider
null

nix-repl> nixosConfigurations.test.config.security.acme.certs."example.com".email
"default@example.com"
```

As you can see, "example.com" does not have a dnsProvider set, however it does correctly inherit `email`.

### Expected behavior
`nixosConfigurations.test.config.security.acme.certs."example.com".dnsProvider` should be set to the default, `"cloudflare"` in this case.


### Notify maintainers

@aanderse 
@andrew-d
@arianvp
@emilazy
@flokli
@m1cr0man 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210807
