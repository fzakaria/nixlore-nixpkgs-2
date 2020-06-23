From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulsar: init at 2.6.0
Date: Tue, 23 Jun 2020 11:03:54 +0000
Message-ID: <91348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91348
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds a package for Apache Pulsar, based on the Apache Zookeeper package.  In a followup PR, I'll add a service to run Pulsar.

###### Testing pulsar

  Pulsar requires configuration to start, here's an example script to start all the pieces:
After building pulsar to `./result` (`nix-build -A pulsar ~/nixpkgs/default.nix`):
```
export PULSAR_LOG_DIR=/tmp/pulsar/logs
mkdir -p /tmp/pulsar/conf
export PULSAR_ZK_CONF=/tmp/pulsar/conf/zookeeper.conf
cat <<-EOF > /tmp/pulsar/conf/zookeeper.conf
  # remember to "echo 1 > /tmp/pulsar/zookeeper/myid"
  clientPort=2181
  dataDir=/tmp/pulsar/zookeeper
  autopurge.purgeInterval=1
  initLimit=5
  syncLimit=2
  tickTime=2000
EOF
export PULSAR_BOOKKEEPER_CONF=/tmp/pulsar/conf/bookkeeper.conf
cat <<-EOF > /tmp/pulsar/conf/bookkeeper.conf
  zkServers=localhost:2181
  advertisedAddress=127.0.0.1

  journalDirectories=/tmp/pulsar/bk-journal
  ledgerDirectories=/tmp/pulsar/bk-ledger
  storage.range.store.dirs=/tmp/pulsar/bk-range-store-dirs
EOF
export PULSAR_BROKER_CONF=/tmp/pulsar/conf/broker.conf
cat <<-EOF > /tmp/pulsar/conf/broker.conf
  zookeeperServers=127.0.0.1:2181
  configurationStoreServers=127.0.0.1:2181
  clusterName=pulsar-cluster-1

  # to not conflict with the bookkeeper admin interface
  webServicePort=8081

  # running it locally, we only have 1 bookkeeper node
  managedLedgerDefaultEnsembleSize=1
  managedLedgerDefaultWriteQuorum=1
  managedLedgerDefaultAckQuorum=1
EOF
export PULSAR_CLIENT_CONF=/tmp/pulsar/conf/client.conf
cat <<-EOF > /tmp/pulsar/conf/client.conf
  webServiceUrl=http://127.0.0.1:8081
  brokerServiceurl=pulsar://127.0.0.1:6650
EOF

# Start zookeeper, using the bundled pulsar version
result/bin/pulsar zookeeper &
# One time setup, required to start bookkeeper
result/bin/pulsar initialize-cluster-metadata \
    --cluster pulsar-cluster-1 \
    --zookeeper 127.0.0.1:2181 \
    --configuration-store 127.0.0.1:2181 \
    --web-service-url http://127.0.0.1:8080 \
    --broker-service-url pulsar://127.0.0.1:6650
# Start bookkeeper using the bundled pulsar version
result/bin/pulsar bookie &

# Start pulsar message broker
result/bin/pulsar broker
```
You can create a test message consumer in another terminal:
```
result/bin/pulsar-client consume "test-topic" --subscription-name "test-subscription"
```
And send a message in a separate terminal:
```
result/bin/pulsar-client produce "test-topic" --messages "Yay a test message!"
```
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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91348
base-commit: bdb59380a39d63fb3b0f22b90f3fcaf40686e0d7
