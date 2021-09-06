From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openstackclient: init at 1.5
Date: Mon, 06 Sep 2021 22:07:02 +0000
Message-ID: <134282.rc703080819@nixpkgs.nixlore.dev>
In-Reply-To: <134282.patch.044f8295c2bb@nixpkgs.nixlore.dev>
References: <134282@nixpkgs.nixlore.dev> <134282.patch.044f8295c2bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134282#discussion_r703080819
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstacksdk/default.nix b/pkgs/development/python-modules/openstacksdk/default.nix
> @@ -0,0 +1,41 @@
> +{ lib, buildPythonPackage, fetchPypi
> +, pbr, pyyaml, appdirs, requestsexceptions, jsonpatch, os-service-types, keystoneauth1, munch, decorator, jmespath, iso8601, netifaces, dogpile_cache, cryptography, importlib-metadata }:

To fix tests, add:
```
, hacking, coverage, ddt, fixtures, jsonschema, prometheus_client, requests-mock, statsd, stestr, testscenarios, testtools, oslo-config, oslotest
}
```
```
  checkInputs = [
    hacking
    coverage
    ddt
    fixtures
    jsonschema
    prometheus_client
    oslo-config
    oslotest
    requests-mock
    statsd
    stestr
    testscenarios
    testtools
  ];

  checkPhase = ''
    stestr run -e <(echo "openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_wait
    openstack.tests.unit.cloud.test_volume_backups.TestVolumeBackups.test_delete_volume_backup_force
    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_error_396
    openstack.tests.unit.image.v2.test_proxy.TestImageProxy.test_wait_for_task_wait
    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_fails
    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_with_none
    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match_different_attribute
    openstack.tests.unit.test_resource.TestWaitForStatus.test_status_match")
  '';
```
