From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: terraform-providers: don't update to non-stable versions
Date: Mon, 16 May 2022 16:53:27 +0000
Message-ID: <173286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173286
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Right now, the list of providers contains a provider which is an alpha version (`equinix/metal`: https://github.com/NixOS/nixpkgs/blame/0659e76d17ec294b07bd78e6f071ef360b89b73d/pkgs/applications/networking/cluster/terraform-providers/providers.json#L725). Terraform treats these specially, and requires you to opt-in by explicitly specifying the version of the provider, which makes configurations using `withPlugins` brittle.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a terraform configuration that requires the `metal = { source = "equinix/metal" }` provider
2. `terraform init`
3. Observe the following error:
```
│ Error: Failed to query available provider packages                                                                    
│                                                           
│ Could not retrieve the list of available versions for provider equinix/metal: no                                      
│ available releases match the given constraints                                                                        

```
4. Add `version = "3.3.0-alpha.3"` and rerun `terraform init`
5. Observe success

### Expected behavior
I'd expect for the https://github.com/NixOS/nixpkgs/blob/0659e76d17ec294b07bd78e6f071ef360b89b73d/pkgs/applications/networking/cluster/terraform-providers/update-provider script to not commit this non-stable version so that updating Nixpkgs (and thus potentially the provider(s)) does not break terraform configurations.

### Screenshots
N/A.

### Additional context
N/A.

### Notify maintainers

@zowoq

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05.20220504.39574c6-cosmere`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220426_35393dc`
 - channels(root): `""`
 - channels(vin): `""`
 - nixpkgs: `/nix/store/hfv5p16i11jkgmyyyxays98bh5hap6z2-source/compat`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173286
