From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grafana: false-positive warning about provisioning with secureJsonData
Date: Sun, 03 Sep 2023 22:32:54 +0000
Message-ID: <253190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253190
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option `services.grafana.provision.datasources.settings.datasources.*.secureJsonData` allows setting `secureJsonData` while [provisioning data sources](https://grafana.com/docs/grafana/latest/administration/provisioning/#data-sources) for Grafana.

`secureJsonData` (along with `jsonData`) is used e.g. to set custom request headers for Grafana to send along with any operation involving that data source. They have a [rather odd encoding of header names and values into both `jsonData` and `secureJsonData`](https://grafana.com/docs/grafana/latest/administration/provisioning/#custom-http-headers-for-data-sources).

[Grafana Mimir](https://grafana.com/oss/mimir/) in multi-tenancy mode (default) requires the `X-Scope-OrgID` header to be passed with every request to determine the calling tenant. The value of that header in a Grafana data source is fixed, and not sensitive, yet resides in `secureJsonData` due to the required header value encoding scheme.

There is a warning in the Grafana module to prevent people from accidentally leaking secrets into the Nix store while using `secureJsonData`, and it is smart enough to not warn when the value is only indirectly contained via [an environment variable or file provider](https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#variable-expansion):

https://github.com/NixOS/nixpkgs/blob/c021404209bb175a2101d8d0683004a173dde6cf/nixos/modules/services/monitoring/grafana.nix#L1780-L1797

The issue is that it doesn't seem to account for the possibility of insensitive information in `secureJsonData`, and there is no way to disable the warning after manual verification that it doesn't apply. I can think of a few options:

- Disable the warning entirely: all secrets set as option values where the user doesn't specifically use a secrets management approach to prevent store inclusion ends up leaking those secrets into the store. Warning for every such option is repetitive, and adds complexity to modules.
  - But of course, not everyone is aware of this, and could benefit from the warning. It would feel wrong to take away a safety measure for something that could mislead users by its name (secure).
- Add an option to disable the warning, either globally, or per data source/secret.
  - Is there any precedent for acknowledging/silencing warnings in this manner?
- Leave it, and just write the insensitive values to a file, then rely on file variable expansion to evade the warning.
  - My current workaround, ideally temporary.

What is the best way of supporting this usecase without triggering a warning?

### Steps To Reproduce

Provision a data source with a custom header via `secureJsonData`.

### Expected behavior

There is no warning, or the warning can be silenced.

### Notify maintainers

@Ma27 @KFearsoff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253190
