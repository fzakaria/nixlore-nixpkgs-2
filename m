From: "rickhull" <rickhull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AdGuardHome settings should have a schema_version
Date: Sun, 22 May 2022 00:26:28 +0000
Message-ID: <173938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173938
X-GitHub-Login: rickhull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/nixos/modules/services/networking/adguardhome.nix#L64

The package is configured via `settings`, which corresponds to `/var/lib/AdGuardHome/AdGuardHome.yaml` on the filesystem.  There have been some schema changes to this yaml file, and while explicit versioning may not have been necessary earlier, it appears to be necessary now.  The user is able to set `schema_version = 12;` (corresponding to the version of the package), but I think the package should do this by default.

If the user attempts to populate `settings` using the latest schema, but without setting `schema_version = 12;`, **the build will fail**, as the supplied configuration will be brought from schema version 0 up to schema version 12, and the latest schema will fail config checks against, say, schema version 0.

### Steps To Reproduce
Steps to reproduce the behavior:

```
  services.adguardhome = {
    enable = true;

    # just the http(s) admin interface
    port = 3000;
    openFirewall = true;

    # corresponds to /var/lib/AdGuardHome/AdGuardHome.yaml
    settings = {
      # schema_version = 12;
      dns = {
        bind_hosts = ["0.0.0.0"];

        # query logging
        querylog_enabled = true;
        querylog_file_enabled = true;
        querylog_interval = "24h";
        querylog_size_memory = 1000;   # entries
        anonymize_client_ip = false;   # for now

        # adguard
        protection_enabled = true;
        blocking_mode = "default";     # NXDOMAIN
        filtering_enabled = true;

        # upstream DNS
        upstream_dns = [
          "8.8.8.8"     # google
          "8.8.8.4"     # google
        ];
        # if upstream has any hostnames
        bootstrap_dns = ["192.168.1.1"];  # ask the gateway

        # caching
        cache_size = 536870912;  # 512 MB
        cache_ttl_min = 1800;    # 30 min
        cache_optimistic = true; # return stale and then refresh
      };
```
`nixos-rebuild switch`

ACTUAL RESULT: build fails, --check-config fails against early schema versions

EXPECTED RESULT: build succeeds, --check-config passes

@CRTified
@lunik1
@aanderse 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.39, NixOS, 22.05 (Quokka), 22.05pre377845.43ff6cb1c02`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos-22.05pre377845.43ff6cb1c02"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173938
