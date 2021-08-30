From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slimserver: Installation of third party plugin fails due to missing Zip module
Date: Mon, 30 Aug 2021 10:26:32 +0000
Message-ID: <136161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136161
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to install and activate some third party plugins from Slimserver UI's "plugin" settings page the system correctly asks me if I want to restart the server immediately. If I choose "yes" the service restarts but the wanted plugin is not  on the list of those activated.
Looking into the logs of the service I found out this line:
```
[21-08-30 11:57:16.1597] Slim::Utils::PluginDownloader::extract (102) error loading Archive::Zip Can't locate Archive/Zip.pm in @INC (you may need to install the Archive::Zip module) ....
```

... which is emitted during (re)startup. I think that this maybe this module is missing from the service closure?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the `slimserver` service;
2. From the service web UI click on `settings` link on the lower right;
3. On the new opened web page go to the `plugin` tab;
4. Check the following third party plugins `Band's Campout`;
5. Click on to `apply` and `restart now`;
6. After a few seconds refresh the page and verify the activation of the selected plugin;

### Expected behavior
To find the plugin active and ready to use after point 6.

### Additional context
I'm using the 21.05 package and NixOS module.

### Notify maintainers
@phile314 
### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.12, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2734.74d017edb67, unstable-21.11pre312125.21c937f8cb1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute:
  - slimserver
module:
  - "./nixos/modules/services/audio/slimserver.nix"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/136161
