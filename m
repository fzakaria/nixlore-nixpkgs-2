From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixopsUnstable: error: while evaluating 'zipAttrs'
Date: Mon, 13 Sep 2021 17:27:09 +0000
Message-ID: <137674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137674
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not working nixopsUnstable in master branch.

nixops info --all
```
error: while evaluating 'zipAttrs' at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:17:14, called from /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:38:13:
while evaluating 'call' at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:12:10, called from /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:36:11:
attribute 'getFlake' missing, at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:20:16
error: evaluation of the deployment specification failed
```
If use nixUnstable this error:
```
error: attribute 'nixopsConfigurations' missing

       at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:20:15:

           19|
           20|   flakeExpr = (builtins.getFlake flakeUri).outputs.nixopsConfigurations.default;
             |               ^
           21|

       … while evaluating the attribute 'outputs.nixopsConfigurations.default'

       at «string»:47:70:

           46|
           47|           result = outputs // sourceInfo // { inherit inputs; inherit outputs; inherit sourceInfo; };
             |                                                                      ^
           48|         in

       … while evaluating 'call'

       at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:12:10:

           11| let
           12|   call = x: if builtins.isFunction x then x args else x;
             |          ^
           13|

       … from call site

       at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:36:11:

           35|       ++ optional (flakeUri != null)
           36|         ((call flakeExpr) // { _file = "<${flakeUri}>"; });
             |           ^
           37|

       … while evaluating 'zipAttrs'

       at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:17:14:

           16|
           17|   zipAttrs = set: builtins.listToAttrs (
             |              ^
           18|     map (name: { inherit name; value = builtins.catAttrs name set; }) (builtins.concatMap builtins.attrNames set));

       … from call site

       at /nix/store/8cimyj57i2hjnzlhmss09gcqi2aap124-python3-3.9.6-env/lib/python3.9/site-packages/nix/eval-machine-info.nix:38:13:

           37|
           38|   network = zipAttrs networks;
             |             ^
           39|
error: evaluation of the deployment specification failed

```
### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.19-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre306131.39bce8345f3"`
 - channels(user): `"nixpkgs-2009-20.09beta1346.05334ad7852"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137674
