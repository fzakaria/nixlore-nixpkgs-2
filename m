From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: synapse will not start if services.matrix-synapse.settings.trusted_key_servers does not specify verify_keys
Date: Fri, 11 Mar 2022 12:50:57 +0000
Message-ID: <163669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163669
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not specifying `verify_keys` in any of the  `services.matrix-synapse.settings.trusted_key_servers` submodules will cause synapse to fail to start. This setting is specified as optional by usptream https://matrix-org.github.io/synapse/latest/usage/configuration/homeserver_sample_config.html.

Error message:
```
[2541475.987207] synapse_homeserver[299]: Error in configuration:
[2541475.987473] synapse_homeserver[299]:   Unable to parse 'trusted_key_servers': None is not of type 'object'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.matrix-synapse.settings.trusted_key_servers` to e.g.
```nix
trusted_key_servers = [
  { server_name = "matrix.org"; }
];
```
2. Start the synapse service

### Expected behavior
Synapse should start

### Additional context
Workaround: set `verify_keys` to an empty set.

### Notify maintainers

@Ma27 @fadenb @mguentner @Ekleog @Ralith @dandellion @sumnerevans @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163669
