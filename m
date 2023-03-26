From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [improvement] use makeWrapper to generate entrypoint executables
Date: Sun, 26 Mar 2023 14:47:04 +0000
Message-ID: <223257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223257
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Many packages build the entrypoint by using the following pattern 
- `echo '* shebang *' >> $out/bin/package`
- `echo 'binary flags' >> $out/bin/package`
- `chmod +w $out/bin/package`

It works? Yes. But with makeWrapper that would be like:

```
makeWrapper shebang_binary $out/bin/package --add-flags * flags * 
```


### Steps to reproduce
To find potential examples you will need ripgrep. In the root of your cloned nixpkgs repo run:

```
rg 'echo "#!' pkgs
```


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223257
