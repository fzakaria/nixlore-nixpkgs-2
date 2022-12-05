From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: resilio config file generation fails when there are no secrets configured
Date: Mon, 05 Dec 2022 00:35:18 +0000
Message-ID: <204559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204559
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

#125803 introduced storing secrets outside of the nix store, but does not handle the case where the webui manages all of the secrets, and `shadeFolders` is an empty list.
```nix
  createConfig = pkgs.writeShellScriptBin "create-resilio-config" ''                                                                                
    ${pkgs.jq}/bin/jq \                                                  
      '.shared_folders |= map(.secret = $ARGS.named[.dir])' \                                                                                       
      ${                                                                                                                                            
        lib.concatMapStringsSep " \\\n  "                                                                                                           
        (entry: ''--arg '${entry.dir}' "$(cat '${entry.secretFile}')"'')                                                                            
        sharedFoldersSecretFiles                                                                                                                    
      } \                                                                                                                                           
      <${configFile} \                                                   
      >${runConfigPath}                                                  
  '';                     
```
this will run `jq` with a null argument.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204559
