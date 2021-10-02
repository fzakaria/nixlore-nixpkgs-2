From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix escape on updateScript of fluxcd, k3s, linode-cli
Date: Sat, 02 Oct 2021 16:55:25 +0000
Message-ID: <140300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140300
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Escape value for sed on updateScript at:
* k3s
* fluxcd
* linode-cli

Derivation hash occasionally has `"\"` character leading `sed` to fail.

--

updateScript `fluxcd` logs at:
https://r.ryantm.com/log/updatescript/fluxcd/2021-10-01.log
  * Notice:
    /var/cache/nixpkgs-update/updatescript/nixpkgs/pkgs/applications/networking/cluster/fluxcd/update.sh: line 17: $2: *unbound variable*

Hopefully it will fix it, tested locally only.

--
On `linode-cli`, updateScript seems to be working but package build errors as:
```
nix build failed.
# ...
No spec baked.  Please bake by calling this script as follows:
  python3 gen_cli.py bake /path/to/spec
Baking...
Could not load spec: unacceptable character #x0000: special characters are not allowed
  in "<unicode string>", position 781759
```Logs at: https://r.ryantm.com/log/updatescript/linode-cli/2021-10-01.log
I have compared outputs of updateScript with manually updating and it matches, values are correct. Less likely to be a problem on the script.
On my host `linode-cli` (updated) builds and runs fine using the values the script outputs. But it fails when run by the bot.

Question is. Why?

@jnetod could reproduce problem by adding Null char to openapi.yaml.

Like this:
```
  postConfigure = ''
    echo -ne '\0' | cat ${spec} - > openapi.yaml
    python3 -m linodecli bake openapi.yaml --skip-config
    cp data-3 linodecli/
  '';
```
I've reproduced it too.
Question: What is causing this?

--

k3s, logs at:
https://r.ryantm.com/log/updatescript/k3s/2021-10-01.log

No idea!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/140300
base-commit: 33a806db8030a79957e321309e715e34ddd764c0
