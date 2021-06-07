From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenStack metadata fetcher fails if no user-data is available
Date: Mon, 07 Jun 2021 22:10:26 +0000
Message-ID: <126127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126127
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The script defined in `openstack-metadata-fetcher.nix` fails if the OpenStack metadata service returns an HTTP 404 response (e.g., because there is no user-data available for an instance)

**To Reproduce**
Steps to reproduce the behavior:
1. Use [nixos-generators](https://github.com/nix-community/nixos-generators) (e.g., `nixos-generate -c ./configuration.nix -f openstack`) to create an OpenStack image (or use any other method convenient that generates an image that integrates ` nixpkgs/nixos/modules/virtualisation/openstack-config.nix`
2. Make image usable in your OpenStack environment
3. Launch instance (without user-data configured!)
4. Wait for errors to show up in the instances log. E.g.,
   ```
   [[0;1;31mFAILED[0m] Failed to start [0;1;39mFetch Metadata on startup[0m.
   See 'systemctl status openstack-init.service' for details.
   ```
**Expected behavior**
* The script that fetches the instance metadata should not fail when encountering non-critical situations
  * While the use of user-data is very common it is not strictly required and therefore should not result in a failure.
  In my use case, the intention was to create a "mostly blank" NixOS instance that fetches an SSH key from the metadata service and then is further configured via other means.

**Workaround**
* To quickly verify my assumption I edited the script in the nix store (I know, very hacky :stuck_out_tongue_winking_eye: ) and added a ` || true` behind the `wget_imds` function call which "fixes" the issue.
  * I am hoping for some input on what a proper fix might look like.
 Ignoring all errors seems equally wrong to the current issue and adding the `--content-on-error` parameter to wget might also be to ignorant?

**Notify maintainers**

@endgame @grahamc (as you both worked on that script in the past)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.650.eaba7870ffc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.05.650.eaba7870ffc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126127
