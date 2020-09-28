From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] python3Packages.azure*: bump, azure-cli: 2.11.1 -> 2.12.1
Date: Mon, 28 Sep 2020 18:14:19 +0000
Message-ID: <99020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99020
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
$ nix-env -f /home/jon/.cache/nixpkgs-review/pr-99020-3/nixpkgs -qaP --xml --out-path --show-trace --meta
4 packages added:
python37Packages.azure-appconfiguration (init at 1.1.0) python37Packages.azure-keyvault-administration (init at 4.0.0b1) python38Packages.azure-appconfiguration (init at 1.1.0) python38Packages.azure-keyvault-administration (init at 4.0.0b1)

64 packages updated:
azure-cli (2.11.1 → 2.12.1) dvc python27Packages.azure-datalake-store (0.0.49 → 0.0.50) python27Packages.azure-mgmt-containerservice (9.3.0 → 9.4.0) python27Packages.azure-mgmt-datafactory (0.12.0 → 0.13.0) python27Packages.azure-mgmt-loganalytics (0.7.0 → 1.0.0) python27Packages.azure-mgmt-sql (0.20.0 → 0.21.0) python37Packages.azure-core (1.8.0 → 1.8.1) python37Packages.azure-datalake-store (0.0.49 → 0.0.50) python3.7-azure-identity python3.7-azure-keyvault python37Packages.azure-keyvault-certificates (4.2.0 → 4.2.1) python3.7-azure-keyvault-keys python3.7-azure-keyvault-secrets python37Packages.azure-mgmt-appconfiguration (0.6.0 → 1.0.1) python37Packages.azure-mgmt-compute (13.0.0 → 17.0.0) python37Packages.azure-mgmt-containerservice (9.3.0 → 9.4.0) python3.7-azure-mgmt-core python37Packages.azure-mgmt-datafactory (0.12.0 → 0.13.0) python37Packages.azure-mgmt-eventhub (4.0.0 → 8.0.0) python37Packages.azure-mgmt-keyvault (2.2.0 → 7.0.0) python37Packages.azure-mgmt-loganalytics (0.7.0 → 1.0.0) python37Packages.azure-mgmt-monitor (0.11.0 → 1.0.1) python37Packages.azure-mgmt-netapp (0.12.0 → 0.13.0) python37Packages.azure-mgmt-network (11.0.0 → 16.0.0) python37Packages.azure-mgmt-resource (10.2.0 → 15.0.0) python37Packages.azure-mgmt-sql (0.20.0 → 0.21.0) python37Packages.azure-mgmt-storage (11.2.0 → 16.0.0) python37Packages.azure-mgmt-synapse (0.3.0 → 0.4.0) python3.7-azure-multiapi-storage python37Packages.azure-storage-blob (12.4.0 → 12.5.0) python3.7-azure-storage-file-share python37Packages.azure-synapse-accesscontrol (0.2.0 → 0.3.0) python37Packages.azure-synapse-spark (0.2.0 → 0.3.0) python3.7-snowflake-connector-python python3.7-snowflake-sqlalchemy python38Packages.azure-core (1.8.0 → 1.8.1) python38Packages.azure-datalake-store (0.0.49 → 0.0.50) python3.8-azure-keyvault python38Packages.azure-keyvault-certificates (4.2.0 → 4.2.1) python3.8-azure-keyvault-keys python3.8-azure-keyvault-secrets python38Packages.azure-mgmt-appconfiguration (0.6.0 → 1.0.1) python38Packages.azure-mgmt-compute (13.0.0 → 17.0.0) python38Packages.azure-mgmt-containerservice (9.3.0 → 9.4.0) python3.8-azure-mgmt-core python38Packages.azure-mgmt-datafactory (0.12.0 → 0.13.0) python38Packages.azure-mgmt-eventhub (4.0.0 → 8.0.0) python38Packages.azure-mgmt-keyvault (2.2.0 → 7.0.0) python38Packages.azure-mgmt-loganalytics (0.7.0 → 1.0.0) python38Packages.azure-mgmt-monitor (0.11.0 → 1.0.1) python38Packages.azure-mgmt-netapp (0.12.0 → 0.13.0) python38Packages.azure-mgmt-network (11.0.0 → 16.0.0) python38Packages.azure-mgmt-resource (10.2.0 → 15.0.0) python38Packages.azure-mgmt-sql (0.20.0 → 0.21.0) python38Packages.azure-mgmt-storage (11.2.0 → 16.0.0) python38Packages.azure-mgmt-synapse (0.3.0 → 0.4.0) python3.8-azure-multiapi-storage python38Packages.azure-storage-blob (12.4.0 → 12.5.0) python3.8-azure-storage-file-share python38Packages.azure-synapse-accesscontrol (0.2.0 → 0.3.0) python38Packages.azure-synapse-spark (0.2.0 → 0.3.0) python3.8-snowflake-connector-python python3.8-snowflake-sqlalchemy

6 packages removed:
python2.7-azure-mgmt-compute (†13.0.0) python2.7-azure-mgmt-eventhub (†4.0.0) python2.7-azure-mgmt-monitor (†0.11.0) python2.7-azure-mgmt-network (†11.0.0) python2.7-azure-mgmt-resource (†10.2.0) python2.7-azure-mgmt-storage (†11.2.0)

https://github.com/NixOS/nixpkgs/pull/99020
68 packages built:
azure-cli dvc-with-remotes python27Packages.azure-datalake-store python27Packages.azure-mgmt-containerservice python27Packages.azure-mgmt-datafactory python27Packages.azure-mgmt-loganalytics python27Packages.azure-mgmt-sql python37Packages.azure-appconfiguration python37Packages.azure-core python37Packages.azure-datalake-store python37Packages.azure-identity python37Packages.azure-keyvault python37Packages.azure-keyvault-administration python37Packages.azure-keyvault-certificates python37Packages.azure-keyvault-keys python37Packages.azure-keyvault-secrets python37Packages.azure-mgmt-appconfiguration python37Packages.azure-mgmt-compute python37Packages.azure-mgmt-containerservice python37Packages.azure-mgmt-core python37Packages.azure-mgmt-datafactory python37Packages.azure-mgmt-eventhub python37Packages.azure-mgmt-keyvault python37Packages.azure-mgmt-loganalytics python37Packages.azure-mgmt-monitor python37Packages.azure-mgmt-netapp python37Packages.azure-mgmt-network python37Packages.azure-mgmt-resource python37Packages.azure-mgmt-sql python37Packages.azure-mgmt-storage python37Packages.azure-mgmt-synapse python37Packages.azure-multiapi-storage python37Packages.azure-storage-blob python37Packages.azure-storage-file-share python37Packages.azure-synapse-accesscontrol python37Packages.azure-synapse-spark python37Packages.snowflake-connector-python python37Packages.snowflake-sqlalchemy python38Packages.azure-appconfiguration python38Packages.azure-core python38Packages.azure-datalake-store python38Packages.azure-keyvault python38Packages.azure-keyvault-administration python38Packages.azure-keyvault-certificates python38Packages.azure-keyvault-keys python38Packages.azure-keyvault-secrets python38Packages.azure-mgmt-appconfiguration python38Packages.azure-mgmt-compute python38Packages.azure-mgmt-containerservice python38Packages.azure-mgmt-core python38Packages.azure-mgmt-datafactory python38Packages.azure-mgmt-eventhub python38Packages.azure-mgmt-keyvault python38Packages.azure-mgmt-loganalytics python38Packages.azure-mgmt-monitor python38Packages.azure-mgmt-netapp python38Packages.azure-mgmt-network python38Packages.azure-mgmt-resource python38Packages.azure-mgmt-sql python38Packages.azure-mgmt-storage python38Packages.azure-mgmt-synapse python38Packages.azure-multiapi-storage python38Packages.azure-storage-blob python38Packages.azure-storage-file-share python38Packages.azure-synapse-accesscontrol python38Packages.azure-synapse-spark python38Packages.snowflake-connector-python python38Packages.snowflake-sqlalchemy
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99020
base-commit: 55dc3b76f0ca1dd62d158b92a637fe484df5227d
