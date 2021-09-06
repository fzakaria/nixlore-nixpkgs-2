From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] pythonPackages.openstack: init
Date: Mon, 06 Sep 2021 00:54:29 +0000
Message-ID: <136825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136825
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial port of OpenStack packages (25 to start).

---

Tests are disabled because they are too tricky to get right. I managed to enable tests on several packages but as they have cyclic dependencies between them that couldn't get around by the usual workarounds I've come to disable them all (and I've dropped all the tests code). I don't plan spending anymore time on getting tests enabled here. All packages and applications seem to be working fine. It's just tests really.

---

To build:
```
nix build \
  .#python3Packages.openstack-debtcollector \
  .#python3Packages.openstack-docstheme \
  .#python3Packages.openstack-hacking \
  .#python3Packages.openstack-keystoneauth1 \
  .#python3Packages.openstack-os-client-config \
  .#python3Packages.openstack-os-service-types \
  .#python3Packages.openstack-osc-lib \
  .#python3Packages.openstack-oslo_concurrency \
  .#python3Packages.openstack-oslo_config \
  .#python3Packages.openstack-oslo_context \
  .#python3Packages.openstack-oslo_i18n \
  .#python3Packages.openstack-oslo_log \
  .#python3Packages.openstack-oslo_serialization \
  .#python3Packages.openstack-oslo_utils \
  .#python3Packages.openstack-oslotest \
  .#python3Packages.openstack-osprofiler \
  .#python3Packages.openstack-pbr \
  .#python3Packages.openstack-python-cinderclient \
  .#python3Packages.openstack-python-client \
  .#python3Packages.openstack-python-keystoneclient \
  .#python3Packages.openstack-python-manilaclient \
  .#python3Packages.openstack-python-novaclient \
  .#python3Packages.openstack-sdk \
  .#python3Packages.openstack-tempest
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136825
base-commit: fc7e18562b96026e28e52a01dae318a1af0673f5
