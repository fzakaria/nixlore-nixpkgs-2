From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: update all
Date: Fri, 25 Sep 2020 21:24:44 +0000
Message-ID: <98760.c699162456@nixpkgs.nixlore.dev>
In-Reply-To: <98760@nixpkgs.nixlore.dev>
References: <98760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98760#issuecomment-699162456
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break quite some providers that currently work:

```
70 packages failed to build:
terraform-full terraform-providers.akamai terraform-providers.alicloud terraform-providers.aviatrix terraform-providers.azure-classic terraform-providers.bigip terraform-providers.brightbox terraform-providers.circonus terraform-providers.ciscoasa terraform-providers.clc terraform-providers.cloudflare terraform-providers.constellix terraform-providers.datadog terraform-providers.digitalocean terraform-providers.dme terraform-providers.exoscale terraform-providers.fastly terraform-providers.flexibleengine terraform-providers.fortios terraform-providers.gitlab terraform-providers.google terraform-providers.google-beta terraform-providers.gridscale terraform-providers.hashicups terraform-providers.hcloud terraform-providers.heroku terraform-providers.huaweicloud terraform-providers.huaweicloudstack terraform-providers.icinga2 terraform-providers.lacework terraform-providers.launchdarkly terraform-providers.librato terraform-providers.linode terraform-providers.logentries terraform-providers.mongodbatlas terraform-providers.ncloud terraform-providers.newrelic terraform-providers.nomad terraform-providers.ns1 terraform-providers.nsxt terraform-providers.okta terraform-providers.oktaasa terraform-providers.openstack terraform-providers.opentelekomcloud terraform-providers.opsgenie terraform-providers.ovh terraform-providers.packet terraform-providers.pagerduty terraform-providers.panos terraform-providers.pass terraform-providers.prismacloud terraform-providers.rancher2 terraform-providers.scaleway terraform-providers.selectel terraform-providers.signalfx terraform-providers.softlayer terraform-providers.stackpath terraform-providers.sumologic terraform-providers.tencentcloud terraform-providers.terraform terraform-providers.triton terraform-providers.turbot terraform-providers.ucloud terraform-providers.ultradns terraform-providers.venafi terraform-providers.vra7 terraform-providers.vultr terraform-providers.wavefront terraform_0_11-full terragrunt

50 packages built:
terraform-providers.aci terraform-providers.ad terraform-providers.auth0 terraform-providers.avi terraform-providers.aws terraform-providers.azuread terraform-providers.azuredevops terraform-providers.azurerm terraform-providers.baiducloud terraform-providers.checkpoint terraform-providers.cloudamqp terraform-providers.cloudscale terraform-providers.cohesity terraform-providers.consul terraform-providers.ct terraform-providers.docker terraform-providers.dome9 terraform-providers.genymotion terraform-providers.github terraform-providers.hedvig terraform-providers.helm terraform-providers.ibm terraform-providers.influxdb terraform-providers.infoblox terraform-providers.ksyun terraform-providers.kubernetes terraform-providers.kubernetes-alpha terraform-providers.mailgun terraform-providers.matchbox terraform-providers.mso terraform-providers.nutanix terraform-providers.oci terraform-providers.opennebula terraform-providers.postgresql terraform-providers.profitbricks terraform-providers.pureport terraform-providers.rabbitmq terraform-providers.random terraform-providers.rubrik terraform-providers.secret terraform-providers.sops terraform-providers.spotinst terraform-providers.tfe terraform-providers.tls terraform-providers.vault terraform-providers.vcd terraform-providers.vsphere terraform-providers.vthunder terraform-providers.yandex terraform_plugins_test
```

Looking at the build logs, it seems most of them don't ship a `vendor` folder, so we'd need to calculate `modSha256` for each of them :-/
