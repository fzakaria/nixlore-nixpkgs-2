From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keycloak: CRC errors on keycloak 17.0.1
Date: Tue, 26 Apr 2022 23:26:30 +0000
Message-ID: <170539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170539
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It is impossible to enable Keycloak ≥ 17.0.1 at the moment with the NixOS module, as the `confFile` seems to introduce CRC errors after Quarkus augmentation process.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.keycloak.enable = true;`
2. `nixos-rebuild switch`
3. failure.

### Expected behavior

Building Keycloak with the configuration file should not introduce CRC errors.

### Screenshots
```
2022-04-26 23:22:29,709 INFO  [io.quarkus.deployment.QuarkusAugmentor] (main) Quarkus augmentation completed in 41351ms
building '/nix/store/g4ly72sp0qrh72g0f0vk1mwwnxdfz311-stage-2-init.sh.drv'...
ERROR: Failed to run 'build' command.
ERROR: Failed to update server configuration.
ERROR: Failed to load persisted properties from /build/source/bin/../lib/quarkus/generated-bytecode.jar
ERROR: invalid entry CRC (expected 0x6480a055 but got 0xda0e3380)
For more details run the same command passing the '--verbose' option. Also you can use '--help' to see the details about the usage of the particular command.
error: builder for '/nix/store/h0fc0f8b2hh1xmwbv5d30si2lx5f71a3-keycloak-17.0.1.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/zrzjbw3agf1vy9193wrmlv7qjsmw6nql-system-path.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-acme-dns-0.8.drv-3/go-build3786141733': Directory not empty
error: 1 dependencies of derivation '/nix/store/h5sc8gg3i90vi047zcwlmj7mk69h1x7s-unit-keycloak.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjgjk18p8i5cg4i2hmj4n2ydrf8d6g0q-nixos-system-core-services-01-22.05.git.7f4a8f37d46.drv' failed to build
```

is quite precise.


### Additional context

This might be related to some JRE runtimes issues with some precise Java versions, I'm trying the "default" one on nixpkgs-unstable-small and adoptjdk-open-jre (v11), and will try more in the future.

### Notify maintainers

@talyz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre369756.75ad56bdc92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0pre20220411_f7276bc`
 - channels(root): `"home-manager, nixos, sops-nix"`
 - channels(raito): `"home-manager, nixgl, nixpkgs-21.11pre319254.b5182c214fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Not relevant to this problem as this is on a target server, the right nixpkgs revision is: `7f4a8f37d4621b27fc0c4eeb3880ecf1cb055371`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170539
