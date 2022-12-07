From: "adam-gaia" <adam-gaia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing: device ID has trailing '\n' when read with builtins.readFile
Date: Wed, 07 Dec 2022 00:28:59 +0000
Message-ID: <204891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204891
X-GitHub-Login: adam-gaia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Syncthing config generated from `services.syncthing.devices.<name>.id = (builtins.readFile <file>);` contains extra characters `\n`, immediately following the device id. Syncthing is unable to interpret this part of the config file (device ID is noted as too long due to the trailing characters) and will not add the device. The `\n` is not a newline, but the literal characters `\` and `n`.

When the device id is inserted as a literal string, the syncthing config is generated without any issues.

I do not know if this is an issue with `syncthing.services` or `builtins.readFile`.

### Steps To Reproduce
Steps to reproduce the behavior:
#### On device 1
1. Create a syncthing server. Note the device ID

#### Senario 1: using builtins.readFile
All following steps should be ran on device 2
1. Remove any existing syncthing config
```bash
rm -rf ~/.config/USERNAME/syncthing # Replace USERNAME
```
3. Save the ID of device 1 to a file. Be sure this file does not contain a trailing newline
```bash
echo -n "DEVICE 1 ID" > ./id
nix-instantiate --eval -E 'builtins.readFile ./id` # Confirms no newline
```
4. Import this minimal example into a NixOS config
```nix
{ config, pkgs, lib, ...}:
{
  services.syncthing = {
    enable = true;
    dataDir = "/home/USERNAME/Documents";
    configDir = "/home/USERNAME/.config/syncthing";
    user = "USERNAME";
    group = "users";

    overrideDevices = true;
    overrideFolders = true;

    devices = {
      "device1" = {
        name = "device1";
         # The other device's syncthing ID is read from a file
        id = (builtins.readFile ./id);
      };
    };
  };
}
```
5. Rebuild
```bash
sudo nixos-rebuild switch <specific arguments omitted>
```
6. Check the syncthing logs
```bash
sudo journalctl -u syncthing.service
```
Scroll to the bottom and you should see a warning noting that the device ID is too long. There you can see the trailing `\n` characters as part of the device ID. Note that I've omitted my own device ID for privacy.
```
Dec 06 16:34:45 hostname syncthing[30370]: [7473F] 2022/12/06 16:34:45 WARNING: Decoding posted config: "<OMITTED>\n": device ID invalid: incorrect length
```
Additionally, you can see the same message as a warning pop-up in the syncthing web UI. It takes 30-120 seconds for the message to appear.

#### Senario 2: hard-coding device ID
Again, all steps should be ran on device 2
1. Stop the syncthing service
```bash
sudo systemctl stop syncthing.service
```
2. Remove the existing syncthing config
```bash
rm -rf ~/.config/USERNAME/syncthing # Replace USERNAME
```
3. Import this minimal example into a NixOS config. Note that this time we hard-code the ID of device 1 in this file instead of reading it from another file. I've omitted mine for privacy.
```nix
{ config, pkgs, lib, ...}:
{
  services.syncthing = {
    enable = true;
    dataDir = "/home/USERNAME/Documents";
    configDir = "/home/USERNAME/.config/syncthing";
    user = "USERNAME";
    group = "users";

    overrideDevices = true;
    overrideFolders = true;

    devices = {
      "test" = {
        name = "test";
        id = "<OMITTED>"; # The other device's syncthing ID
      };
    };
  };
}
```
5. Rebuild
```bash
sudo nixos-rebuild switch <specific arguments omitted>
```
6. Note that syncthing recognizes our device ID and it does not contain extra characters.
```bash
journalctl status -u syncthing.service
```
Output contains `Dec 06 17:02:48 hostname syncthing[32146]: [IN2GJ] 2022/12/06 17:02:48 INFO: Established secure connection to <DEVICE ID OMITTED>`

### Expected behavior
I expect senario one to work just like senario two did. `services.syncthing.devices.<name>.id` should create a valid syncthing config without trailing '\n' characters in the device id.

### Screenshots
N/A

### Additional context
Testing `builtins.readFile` with
```bash
nix-instantiate --eval -E 'builtins.readFile ./id` # Confirms no newline
```
leads me to believe the issue is not readFile. (https://github.com/NixOS/nix/issues/587#issuecomment-122842096)

I think I found the output derivation from senario 1. I've replaced my device ID with all Uppercase A's.
```
/nix/store/dvnaifbwawxinjb8gk3jyny278qw2f43-merge-syncthing-config.drv:
Derive([("out","/nix/store/qkghscw4vizhz6wnvyakxjrlay9yc531-merge-syncthing-config","","")],[("/nix/store/3sjd4vvbdssljiy45a9igjy9kkxd2skq-bash-5.1-p16.drv",["out"]),("/nix/store/5aa85mhfnxd1sivlhjfbppjpbka4zgb4-jq-1.6.drv",["bin"]),("/nix/store/5ywirv8vbacv80a8r2mgjf33hrnrba4d-curl-7.86.0.drv",["bin"]),("/nix/store/78z1gf296d0k6fpwh8w2x5qbcjrrfpvs-libxml2-2.10.3.drv",["bin"]),("/nix/store/ryny3gixpn8syqm4yvsra9x7a29h31wa-dash-0.5.11.5.drv",["out"]),("/nix/store/zq78h7zkai36sc4al4yqmc13y2k19pfi-stdenv-linux.drv",["out"])],["/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],"x86_64-linux","/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash",["-e","/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"],[("allowSubstitutes",""),("buildCommand","# On darwin a script cannot be used as an interpreter in a shebang but\n# there doesn't seem to be a limit to the size of shebang and multiple\n# arguments to the interpreter are allowed.\nif [[ -n \"\" ]] && isScript $interpreter\nthen\n  wrapperInterpreterLine=$(head -1 \"$interpreter\" | tail -c+3)\n  # Get first word from the line (note: xargs echo remove leading spaces)\n  wrapperInterpreter=$(echo \"$wrapperInterpreterLine\" | xargs echo | cut -d \" \" -f1)\n\n  if isScript $wrapperInterpreter\n  then\n    echo \"error: passed interpreter ($interpreter) is a script which has another script ($wrapperInterpreter) as an interpreter, which is not supported.\"\n    exit 1\n  fi\n\n  # This should work as long as wrapperInterpreter is a shell, which is\n  # the case for programs wrapped with makeWrapper, like\n  # python3.withPackages etc.\n  interpreterLine=\"$wrapperInterpreterLine $interpreter\"\nelse\n  interpreterLine=$interpreter\nfi\n\necho \"#! $interpreterLine\" > $out\ncat \"$contentPath\" >> $out\n\nchmod +x $out\n\n"),("buildInputs",""),("builder","/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash"),("cmakeFlags",""),("configureFlags",""),("content","set -efu\n\n# be careful not to leak secrets in the filesystem or in process listings\n\numask 0077\n\n# get the api key by parsing the config.xml\nwhile\n    ! /nix/store/zlc7yqkwgl16zlbrr1pgkspqqhnkwvcs-libxml2-2.10.3-bin/bin/xmllint \\\n        --xpath 'string(configuration/gui/apikey)' \\\n        /home/agaia/.config/syncthing/config.xml \\\n        >\"$RUNTIME_DIRECTORY/api_key\"\ndo sleep 1; done\n\n(printf \"X-API-Key: \"; cat \"$RUNTIME_DIRECTORY/api_key\") >\"$RUNTIME_DIRECTORY/headers\"\n\ncurl() {\n    /nix/store/52fbv6j49khca4cfvwm35fqd984w2520-curl-7.86.0-bin/bin/curl -sSLk -H \"@$RUNTIME_DIRECTORY/headers\" \\\n        --retry 1000 --retry-delay 1 --retry-all-errors \\\n        \"$@\"\n}\n\n# query the old config\nold_cfg=$(curl localhost:8384/rest/config)\n\n# generate the new config by merging with the NixOS config options\nnew_cfg=$(printf '%s\\n' \"$old_cfg\" | /nix/store/2gz75dsr0winhrzlfzbmllx8v94q6wim-jq-1.6-bin/bin/jq -c '. * {\n    \"devices\": ([{\"addresses\":[],\"autoAcceptFolders\":false,\"deviceID\":\"RPQWFIT-FO3Y4ZT-HMV5HVI-CZ223PF-24KONOM-F5A3NX7-7AL3LZ6-NBI26QR\\n\",\"introducer\":false,\"name\":\"helix\"}]),\n    \"folders\": ([{\"devices\":[{\"deviceId\":\"AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA\\n\"}],\"fsWatcherDelayS\":10,\"fsWatcherEnabled\":true,\"id\":\"Documents\",\"ignoreDelete\":false,\"ignorePerms\":false,\"label\":\"Documents\",\"path\":\"/home/agaia/Documents\",\"rescanIntervalS\":3600,\"type\":\"sendreceive\",\"versioning\":null}])\n} * {}')\n\n# send the new config\ncurl -X PUT -d \"$new_cfg\" localhost:8384/rest/config\n\n# restart Syncthing if required\nif curl localhost:8384/rest/config/restart-required |\n   /nix/store/2gz75dsr0winhrzlfzbmllx8v94q6wim-jq-1.6-bin/bin/jq -e .requiresRestart > /dev/null; then\n    curl -X POST localhost:8384/rest/system/restart\nfi\n"),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsH
ostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("doCheck",""),("doInstallCheck",""),("enableParallelBuilding","1"),("enableParallelChecking","1"),("interpreter","/nix/store/v4rnd5kinlwncpbnkym55ywmihzl8f4w-dash-0.5.11.5/bin/dash"),("mesonFlags",""),("name","merge-syncthing-config"),("nativeBuildInputs",""),("out","/nix/store/qkghscw4vizhz6wnvyakxjrlay9yc531-merge-syncthing-config"),("outputs","out"),("passAsFile","buildCommand content"),("patches",""),("preferLocalBuild","1"),("propagatedBuildInputs",""),("propagatedNativeBuildInputs",""),("stdenv","/nix/store/83xy5k2gfx2v596gjwrpk9pwra91ck90-stdenv-linux"),("strictDeps",""),("system","x86_64-linux")])
```
Note the trailing newline with the escaped `\` after the device ID.
```\"deviceId\":\"AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA-AAAAAAA\\n\",
```
### Notify maintainers

@dotlambda and @raindev  have the last few commits here. Could either of you help? Or point me to someone who could? Thank you in advance!

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.11, NixOS, 23.05 (Stoat), 23.05.20221203.61a8a98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.05"`
 - channels(agaia): `""`
 - nixpkgs: `/nix/store/1psqy3qnsxj0kzmfcf67hwiz7aa8kb9b-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204891
