From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linode-cli: updateScript is broken
Date: Wed, 20 Oct 2021 19:34:09 +0000
Message-ID: <142403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142403
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`linode-cli` updateScript is failing with error:
```
Could not load spec: unacceptable character #x0000: special characters are not allowed
  in "<unicode string>", position 780839
```
Logs at: https://r.ryantm.com/log/updatescript/linode-cli/2021-10-20.log

To reproduce problem on your host, try adding:
```
  postConfigure = ''
    echo -ne '\0' | cat ${spec} - > openapi.yaml
    python3 -m linodecli bake openapi.yaml --skip-config
    cp data-3 linodecli/
  '';
```
A test that could be done is to erase the openapi.yaml file from the nix store. Just in case it is some sort of cache or storage issue.

## Pending
Check:
https://r.ryantm.com/log/updatescript/linode-cli/
As the bot machine was rebuilt problem might be gone now. Waiting for a re-run.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142403
