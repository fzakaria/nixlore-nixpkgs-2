From: "sylvainf911" <sylvainf911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ec2_sd_config filters field not generated correctly in yaml
Date: Fri, 12 Feb 2021 16:52:40 +0000
Message-ID: <112919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112919
X-GitHub-Login: sylvainf911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When generating the prometheus.yml file from Nix, the ec2_sd_config type allows to add a `filters`
field with a list of `name` and `value` in attribute sets.

When the `prometheus.yml` file is generated and checked with `promtool`, it returns the following:

```
FAILED: parsing YAML file /nix/store/7b70mdjan99jk922xb1gwk3jfsmrvpmq-prometheus.yml-checkconfig-checked: yaml: unmarshal errors:
line 36: field value not found in type ec2.Filter
```

The generated file being invalid, the Prometheus configuration is not accepted.

**To Reproduce**

Add a `filters` to your `ec2_sd_configs`

```
filters = [
  { name = "instance-state-name"; value = ["running"]; }
];
```
and do a `nixos-rebuild switch`. The promtool should give you an error about `ec2.Filter`.

**Expected behavior**

The Prometheus documentation state the filters value should be named `values` (plural) instead of singular:

https://prometheus.io/docs/prometheus/latest/configuration/configuration/#ec2_sd_config

So the key `values` should be used instead of `value`.

**Notify maintainers**
@willibutz

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.96, NixOS, 20.09.3087.2394284537b (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112919
