From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grafana: assertions leak into provisioned datasources
Date: Mon, 16 Jan 2023 09:51:49 +0000
Message-ID: <211060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211060
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Assertions leak into provisioned datasources (`datasource.yaml`):
```
apiVersion: 1
datasources:
- access: proxy
  assertions:
  - assertion: true
    message: 'The option definition `basicAuthPassword'' in  no longer has any effect;
      please remove it.
[...]
```
### Steps To Reproduce
Steps to reproduce the behavior:
```
nix-instantiate --eval --strict '<nixpkgs/nixos/tests/grafana/provision/default.nix>' -A nodes.provisionNix.services.grafana.provision.datasources.settings.datasources

[ { access = "proxy"; assertions = [ { assertion = true; message = "The option definition `basicAuthPassword' in  no longer has any effect; please remove it.\n`services.grafana.provision.datasources.settings.datasources.<name>.basicAuthPassword` has been removed\nin Grafana 9. Use `secureJsonData` instead.\n\n"; } { assertion = true; message = "The option definition `password' in  no longer has any effect; please remove it.\n`services.grafana.provision.datasources.settings.datasources.<name>.password` has been removed\nin Grafana 9. Use `secureJsonData` instead.\n\n"; } ]; editable = false; name = "Test Datasource"; secureJsonData = null; type = "testdata"; uid = "test_datasource"; url = "localhost"; } ]
```
### Expected behavior
No assertions in the final config (nor, especially, in the final rendered yaml)

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This can lead to impure nixos systems since the source of the module location could depend on the user build the system (that is in fact how we noticed it)

### Notify maintainers
Trying my luck with @KFearsoff :sweat_smile:

### Metadata
Checked on nixos-unstable befc8390 and also recent 22.11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211060
