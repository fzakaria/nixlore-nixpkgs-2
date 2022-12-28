From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Asterisk failed after upgrade from 22.05 to 22.11
Date: Wed, 28 Dec 2022 22:44:29 +0000
Message-ID: <208165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208165
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading from NixOS 22.05 to 22.11 Asterisk failed to load res_geolocation.so. As the pjsip modules depend on this modules, it wasn't activating SIP and therefore Asterisk failed to provide its main functionality to me.

```
Dec 28 21:39:02 pbx1 asterisk[250360]: WARNING[250360]: config_options.c:1102 in xmldoc_update_config_type: Cannot update type 'location' in module 'res_geolocation' because it has no existing documentation!
Dec 28 21:39:02 pbx1 asterisk[250360]: ERROR[250360]: res_geolocation/geoloc_config.c:672 in geoloc_config_load: Failed to register geoloc location object with sorcery
[…]
Dec 28 21:39:03 pbx1 asterisk[250360]: ERROR[250360]: loader.c:2513 in load_modules: res_geolocation declined to load.
Dec 28 21:39:03 pbx1 asterisk[250360]: ERROR[250360]: loader.c:2513 in load_modules: Declined modules which depend on res_geolocation: res_pjsip, res_pjsip_authenticator_digest, res_pjsip_endpoint_identifier_ip, res_pjsip_endpoint_identifier_user, res_pjsip_registrar, res_pjsip_geolocation, res_pjsip_outbound_authenticator_digest, res_pjsip_outbound_publish, res_pjsip_pubsub, res_pjsip_xpidf_body_generator, res_pjsip_dialog_info_body_generator, res_pjsip_mwi_body_
```

### Expected behavior
After updating from NixOS 22.05 to 22.11 Asterisk should continue to be functional.

### Additional context
After searching the internet for the problem, I found that this problem is caused by core-en_US.xml not being rebuilt while compiling asterisk. So I searched for this file in my installation and found it in `/var/lib/asterisk/documentation`. After copying the `documentation` folder from the nix store to this location, Asterisk started to work correctly again.

I'm wondering why I have this folder in `/var/lib/asterisk` at all and it isn't referencing something in the nix store.

### Notify maintainers
@auntie @DerTim1 @yorickvp

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.11 (Raccoon), 22.11.1137.dac57a4eccf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208165
