From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nomad built with nix is unable to load CNI plugins built with nix
Date: Tue, 11 Aug 2020 13:03:38 +0000
Message-ID: <95175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95175
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Nomad built with nix is unable to load CNI plugins built with nix

**To Reproduce**
Steps to reproduce the behavior:
1. Clone `nixpkgs`
2. `cd nixpkgs`
3. `nix build -f. nomad cni-plugins`
4. `./result/bin/nomad agent -dev -plugin-dir=$PWD/result-1/bin`

**Expected behavior**

I expect the nomad agent to start running and to load plugins from the specified plugin directory.

**Screenshots**
```
==> No configuration files loaded
==> Starting Nomad agent...
==> Error starting agent: failed to create plugin loader: failed to initialize plugin loader: failed to fingerprint plugins: 16 errors occurred:
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.
        * Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol.


    2020-08-11T08:53:50.300-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-local args=[/home/cloud/code/nix/nixpkgs/result-1/bin/host-local]
    2020-08-11T08:53:50.300-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-local pid=32436
    2020-08-11T08:53:50.300-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-local
    2020-08-11T08:53:50.301-0400 [DEBUG] agent.plugin_loader.host-local: CNI host-local plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.302-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.302-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-local pid=32436
    2020-08-11T08:53:50.302-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=host-local error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.302-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bandwidth args=[/home/cloud/code/nix/nixpkgs/result-1/bin/bandwidth]
    2020-08-11T08:53:50.302-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bandwidth pid=32442
    2020-08-11T08:53:50.302-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bandwidth
    2020-08-11T08:53:50.303-0400 [DEBUG] agent.plugin_loader.bandwidth: CNI bandwidth plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.303-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.303-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bandwidth pid=32442
    2020-08-11T08:53:50.303-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=bandwidth error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.304-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ipvlan args=[/home/cloud/code/nix/nixpkgs/result-1/bin/ipvlan]
    2020-08-11T08:53:50.304-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ipvlan pid=32448
    2020-08-11T08:53:50.304-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ipvlan
    2020-08-11T08:53:50.305-0400 [DEBUG] agent.plugin_loader.ipvlan: CNI ipvlan plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.305-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.305-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ipvlan pid=32448
    2020-08-11T08:53:50.305-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=ipvlan error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.305-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bridge args=[/home/cloud/code/nix/nixpkgs/result-1/bin/bridge]
    2020-08-11T08:53:50.305-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bridge pid=32454
    2020-08-11T08:53:50.305-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bridge
    2020-08-11T08:53:50.306-0400 [DEBUG] agent.plugin_loader.bridge: CNI bridge plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.307-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.307-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/bridge pid=32454
    2020-08-11T08:53:50.307-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=bridge error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.307-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ptp args=[/home/cloud/code/nix/nixpkgs/result-1/bin/ptp]
    2020-08-11T08:53:50.307-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ptp pid=32460
    2020-08-11T08:53:50.307-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ptp
    2020-08-11T08:53:50.308-0400 [DEBUG] agent.plugin_loader.ptp: CNI ptp plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.308-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.308-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/ptp pid=32460
    2020-08-11T08:53:50.308-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=ptp error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.308-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/firewall args=[/home/cloud/code/nix/nixpkgs/result-1/bin/firewall]
    2020-08-11T08:53:50.308-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/firewall pid=32466
    2020-08-11T08:53:50.308-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/firewall
    2020-08-11T08:53:50.310-0400 [DEBUG] agent.plugin_loader.firewall: CNI firewall plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.310-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.310-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/firewall pid=32466
    2020-08-11T08:53:50.310-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=firewall error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.310-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/static args=[/home/cloud/code/nix/nixpkgs/result-1/bin/static]
    2020-08-11T08:53:50.310-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/static pid=32472
    2020-08-11T08:53:50.310-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/static
    2020-08-11T08:53:50.311-0400 [DEBUG] agent.plugin_loader.static: CNI static plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.311-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.311-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/static pid=32472
    2020-08-11T08:53:50.311-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=static error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.311-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/loopback args=[/home/cloud/code/nix/nixpkgs/result-1/bin/loopback]
    2020-08-11T08:53:50.312-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/loopback pid=32478
    2020-08-11T08:53:50.312-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/loopback
    2020-08-11T08:53:50.313-0400 [DEBUG] agent.plugin_loader.loopback: CNI loopback plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.313-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.313-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/loopback pid=32478
    2020-08-11T08:53:50.313-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=loopback error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.313-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/vlan args=[/home/cloud/code/nix/nixpkgs/result-1/bin/vlan]
    2020-08-11T08:53:50.313-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/vlan pid=32484
    2020-08-11T08:53:50.313-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/vlan
    2020-08-11T08:53:50.314-0400 [DEBUG] agent.plugin_loader.vlan: CNI vlan plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.314-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.314-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/vlan pid=32484
    2020-08-11T08:53:50.314-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=vlan error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.314-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/sbr args=[/home/cloud/code/nix/nixpkgs/result-1/bin/sbr]
    2020-08-11T08:53:50.315-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/sbr pid=32490
    2020-08-11T08:53:50.315-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/sbr
    2020-08-11T08:53:50.316-0400 [DEBUG] agent.plugin_loader.sbr: CNI sbr plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.316-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.316-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/sbr pid=32490
    2020-08-11T08:53:50.316-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=sbr error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.316-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/dhcp args=[/home/cloud/code/nix/nixpkgs/result-1/bin/dhcp]
    2020-08-11T08:53:50.316-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/dhcp pid=32496
    2020-08-11T08:53:50.316-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/dhcp
    2020-08-11T08:53:50.318-0400 [DEBUG] agent.plugin_loader.dhcp: CNI dhcp plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.318-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.318-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/dhcp pid=32496
    2020-08-11T08:53:50.318-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=dhcp error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.318-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/portmap args=[/home/cloud/code/nix/nixpkgs/result-1/bin/portmap]
    2020-08-11T08:53:50.319-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/portmap pid=32502
    2020-08-11T08:53:50.319-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/portmap
    2020-08-11T08:53:50.320-0400 [DEBUG] agent.plugin_loader.portmap: CNI portmap plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.320-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.320-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/portmap pid=32502
    2020-08-11T08:53:50.320-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=portmap error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.320-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/macvlan args=[/home/cloud/code/nix/nixpkgs/result-1/bin/macvlan]
    2020-08-11T08:53:50.320-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/macvlan pid=32508
    2020-08-11T08:53:50.320-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/macvlan
    2020-08-11T08:53:50.321-0400 [DEBUG] agent.plugin_loader.macvlan: CNI macvlan plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.322-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.322-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/macvlan pid=32508
    2020-08-11T08:53:50.322-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=macvlan error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.322-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/tuning args=[/home/cloud/code/nix/nixpkgs/result-1/bin/tuning]
    2020-08-11T08:53:50.322-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/tuning pid=32514
    2020-08-11T08:53:50.322-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/tuning
    2020-08-11T08:53:50.323-0400 [DEBUG] agent.plugin_loader.tuning: CNI tuning plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.323-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.323-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/tuning pid=32514
    2020-08-11T08:53:50.323-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=tuning error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.323-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/flannel args=[/home/cloud/code/nix/nixpkgs/result-1/bin/flannel]
    2020-08-11T08:53:50.323-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/flannel pid=32520
    2020-08-11T08:53:50.323-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/flannel
    2020-08-11T08:53:50.325-0400 [DEBUG] agent.plugin_loader.flannel: CNI flannel plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.325-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.325-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/flannel pid=32520
    2020-08-11T08:53:50.325-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=flannel error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
    2020-08-11T08:53:50.325-0400 [DEBUG] agent.plugin_loader: starting plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-device args=[/home/cloud/code/nix/nixpkgs/result-1/bin/host-device]
    2020-08-11T08:53:50.325-0400 [DEBUG] agent.plugin_loader: plugin started: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-device pid=32526
    2020-08-11T08:53:50.325-0400 [DEBUG] agent.plugin_loader: waiting for RPC address: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-device
    2020-08-11T08:53:50.326-0400 [DEBUG] agent.plugin_loader.host-device: CNI host-device plugin v0.8.6: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.326-0400 [WARN]  agent.plugin_loader: plugin failed to exit gracefully: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin
    2020-08-11T08:53:50.326-0400 [DEBUG] agent.plugin_loader: plugin process exited: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin path=/home/cloud/code/nix/nixpkgs/result-1/bin/host-device pid=32526
    2020-08-11T08:53:50.326-0400 [ERROR] agent.plugin_loader: failed to fingerprint plugin: plugin_dir=/home/cloud/code/nix/nixpkgs/result-1/bin plugin=host-device error="Unrecognized remote plugin message:

This usually means that the plugin is either invalid or simply
needs to be recompiled to support the latest protocol."
```

**Additional context**
I thought it might at first be related to the `version unknown` showing up in the plugin version, but after fixing that issue in https://github.com/NixOS/nixpkgs/pull/95174, I'm still unable to start nomad with these plugins.

**Notify maintainers**
@cstrahan 
@rushmorem @pradeepchhetri @endocrimes

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.47, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(cloud): `"home-manager-19.09"`
 - channels(root): `"nixos-19.09.2505.35eda4aede5, nixos-hardware, nixos-unstable-20.09pre227577.135073a87b7, nixpkgs-unstable-20.09pre227522.d4226e3a4b5"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - nomad
  - cni-plugins
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95175
