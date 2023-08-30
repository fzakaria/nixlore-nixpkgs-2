From: "borg1622" <borg1622@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud service: erroneous extraOptions parsing/conversion
Date: Wed, 30 Aug 2023 21:55:30 +0000
Message-ID: <252445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252445
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Nexcloud module allows to configure `services.nextcloud.extraOptions` which will be appended to Nextclouds `config.php`.
The conversion from `extraOptions` to `config.php` items is faulty in two cases:

1. Parameter name contains a dot `.`,
for example `filelocking.enabled = true;`
this is converted to `'filelocking' => array ( 'enabled' => true, ),`
2. Parameter value contains a list of strings. And these strings containing backslashes `\`.
For example `"OC\Preview\MP3"` is converted to  `"OCPreviewMP3"`
Whereas for example `"OC\\Preview\\MP3"` is converted to  `"OC\\Preview\\MP3"`

The first issue can be circumvented by an unintuitive rewrite to `"filelocking.enabled" = true;`
The second issue cannot be circumvented. It results in stripped backslashes or erroneous escaped backslashes.
Thus in both cases the parameter values cannot be applied to Nextcloud.

### Steps To Reproduce
NixOS configuration snippets (input)
```
services.nextcloud.extraOptions = {
      filelocking.enabled = true;
      enabledPreviewProviders = [
        "OC\Preview\MP3"
        "OC\Preview\TXT"
        "OC\Preview\Imaginary"
      ];
    };
```
then `nixos-rebuild switch` succeded but generates the following faulty `config.php`.
checked by `vi <path-to-nextcloud-base-dir>/config/config.php` OR by `nextcloud-occ config:list`
```
'filelocking' =>                                                                                   
   array (                                                                                            
     'enabled' => true,                                                                               
  ),
'enabledPreviewProviders' =>                                                                       
   array (                                                                                            
    0 => 'OCPreviewMP3',                                                                         
    1 => 'OCPreviewTXT',                                                                                                                                           
    2 => 'OCPreviewImaginary',                                                                   
  ),  
```
**Note 1:** If you try to escape `"OC\Preview\MP3"` by adding slashes `"OC\\Preview\\MP3"` it will end up with double slashes `"OC\\Preview\\MP3"` in the `config.php`
**Note 2:** If you try to use two single quotes `''` as string delimitier and keep the single slahes `\` in NixOS like `''OC\Preview\MP3''` it will end up with double slashes `"OC\\Preview\\MP3"` in the `config.php`, too.

### Expected behavior
The `config.php` should look like this according to the Nextcloud official documentation
for the [paramter list (enabledPreviewProviders)](https://docs.nextcloud.com/server/27/admin_manual/installation/server_tuning.html#previews) and the [dotted parameter (filelocking)](https://docs.nextcloud.com/server/27/admin_manual/configuration_files/files_locking_transactional.html?highlight=filelocking#):
```
'filelocking.enabled' = true,
'enabledPreviewProviders' => [
    'OC\Preview\MP3',
    'OC\Preview\TXT',
    'OC\Preview\Imaginary',
],
```
### Additional context

- I guess the root cause for both issues are the JSON conversion of `extraOptions` in the [NixOS Nextcloud module](https://github.com/NixOS/nixpkgs/blob/2ab91c8d65c00fd22a441c69bbf1bc9b420d5ea1/nixos/modules/services/web-apps/nextcloud.nix#L893C1-L896C16)
But because I'm not fluent in `nix` I don't understand at which place the error is realized or how to solve the issue.
```
$CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
              "${jsonFormat.generate "nextcloud-extraOptions.json" cfg.extraOptions}",
              "impossible: this should never happen (decoding generated extraOptions file %s failed)"
            ));
 ```
- the strings added to Nextclouds `config.php` are delimited by single quotes `'`. Since [PHP does not evaluate](https://www.php.net/manual/en/language.types.string.php#language.types.string.syntax.single) special chars within  single quoted strings, the double backslashes `\\` are treated literally.
- I've documented little more details on Discourse:
https://discourse.nixos.org/t/nextcloud-extraoptions-conversion-issues/32389
- Another user ran into the same issues a few months ago - still unresolved:
https://discourse.nixos.org/t/nextlcoud-with-redis-distributed-cashing-and-file-locking/25321/2

### Notify maintainers
@stuebinm you've introduced this config. Maybe you have a better idea what is wrong here :smile:
@Ma27 @pennae @aanderse @DavHau any suggestions/ideas ?

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05.3056.ea5234e7073d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252445
