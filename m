From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus: Federation scrape configuration leads to invalid param lookup
Date: Sat, 16 Apr 2022 19:58:40 +0000
Message-ID: <168960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168960
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am currently struggling with the ability to configure a valid federation between two Prometheus instances.
Instance A is my Prometheus master and import all scraped values from Instance B with a specific label.
The current module implementation does not result in a valid federation configuration (or i dont get it how to properly escape it).

A minimal setup for a federation is
```
services.prometheus = {
    enable = true;
    port = 9001;
    retentionTime = "30d";
    scrapeConfigs = [
    {
        job_name = "myJob";
        honor_labels = true;
        metrics_path = "/federate";
        params = {
        "match[]" = [ "{myLabel='LabelValue'}" ];
        };
        static_configs = [
        {
            targets = [ "other_host:9001" ];
        }
        ];
    }
    ];
};
```
The problematic part is here the `params` field.
From[ documentation of Prometheus](https://prometheus.io/docs/prometheus/latest/federation/) the match Params has to contain a line like ` - '{job="prometheus"}'`. The specific params from [our module](https://github.com/NixOS/nixpkgs/blob/9c3048dfdbe157c0a96d603f98ce12b0b0b289ff/nixos/modules/services/monitoring/prometheus/default.nix#L315) does define the type as a attribute list of strings, so my example should result in the desired result.

Please notice that the quotes around the LabelValue are important in that case otherwise it does not result in a valid request to a federation instance.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use example code form above
2. Check generated configuration file for missing quotes.
3.  (Optional) Have another Prometheus instance set up and data available to be loaded and verity that no values can be imported

The generated config from aboves example is
```
{
  "alerting": {
    "alertmanagers": []
  },
  "global": {},
  "remote_read": [],
  "remote_write": [],
  "rule_files": [
    "/nix/store/flb9r5zzcbja5l5v7zc6kqpbmy847kwv-rules-checkrules-checked"
  ],
  "scrape_configs": [
    {
      "honor_labels": true,
      "job_name": "myJob",
      "metrics_path": "/federate",
      "params": {
        "match[]": [
          "{myLabel=LabelValue}"
        ]
      },
      "static_configs": [
        {
          "labels": {},
          "targets": [
            "other_host:9001"
          ]
        }
      ]
    }
  ]
}
```
Which is missing the quotes, which are required to be a valid configuration.

The actual error the server may get on loading the data could be something like that
```
1:10: parse error: unexpected identifier "LabelValue" in label matching, expected string
```
(I did just fill in the params as GET like the documentation of Prometheus explains how the federation values are loaded)

### Expected behavior
A user is able to configure a federation via declarative scrapeConfig attribute.

The expected configuration for above's example is
```
{
  "alerting": {
    "alertmanagers": []
  },
  "global": {},
  "remote_read": [],
  "remote_write": [],
  "rule_files": [
    "/nix/store/flb9r5zzcbja5l5v7zc6kqpbmy847kwv-rules-checkrules-checked"
  ],
  "scrape_configs": [
    {
      "honor_labels": true,
      "job_name": "myJob",
      "metrics_path": "/federate",
      "params": {
        "match[]": [
          "{myLabel='LabelValue'}"
        ]
      },
      "static_configs": [
        {
          "labels": {},
          "targets": [
            "other_host:9001"
          ]
        }
      ]
    }
  ]
}

```
### Additional context
I also tried other combinations like
```
params = {
        "match[]" = [ ''{myLabel="LabelValue"}''  ];
};
```
resulting in an escaped value `"{myLabel=\"LabelValue\"}"`, which is also obvious wrong.

I already tried to analyze the issue to some point.
At https://github.com/NixOS/nixpkgs/blob/9c3048dfdbe157c0a96d603f98ce12b0b0b289ff/nixos/modules/services/monitoring/prometheus/default.nix#L38 is the actual writing of the file.

When i do something like with my flake (tank is the hostname of the Prometheus master)
```
:lf .#
pkgs = nixosConfigurations.tank.pkgs
writePrettyJSON = name: x:         
              pkgs.runCommandLocal name { } ''
                echo '${builtins.toJSON x}' | ${pkgs.jq}/bin/jq . > $out
 ''
a = nixosConfigurations.tank.config.services.prometheus.scrapeConfigs
writePrettyJSON "test" a 
```
That should be the minimal part of the config writing without the prior validation logic and results in the expected result `{\"match[]\":[\"{myLabel='LabelValue'}\"]}`
So my assumption is that it gets somewhere on validation broken and that is here:
https://github.com/NixOS/nixpkgs/blob/9c3048dfdbe157c0a96d603f98ce12b0b0b289ff/nixos/modules/services/monitoring/prometheus/default.nix#L51

Sadly i am a newbie on nix language and not able to bring that to a nix repl to play around.

But as the plain write operation does result in a valid configuration i am at least optimistic that i do not do things wrong.

As workaround i can use configText attribute to bring in again the fixed generated config.

### Notify maintainers

@basvandijk @yrd @amarshall

(I have @ the last editor of the file and the persons which edited the section i assume may causes the issue, as the module has no meta tag)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
shawn•~» nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                    [21:44:35]
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220415.5181d59`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168960
