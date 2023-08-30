From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_resholve_API:_Can=E2=80=99t_write_keep_directive_with_absol?= =?utf-8?q?ute_Nix-store_path?=
Date: Wed, 30 Aug 2023 16:07:13 +0000
Message-ID: <252360.c1699458915@nixpkgs.nixlore.dev>
In-Reply-To: <252360@nixpkgs.nixlore.dev>
References: <252360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252360#issuecomment-1699458915
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be a misfeature to make this work the way you're trying it--you don't need to interpolate the absolute store path into the script:
```nix
with import <nixpkgs> { };

resholve.writeScript "example"
{
  inputs = [
    "${git}/libexec/git-core"
  ];
  interpreter = "${bash}/bin/bash";
  execer = [
    "cannot:${git}/libexec/git-core/git-rev-parse"
  ];
} ''
  git-rev-parse HEAD
''
```
```console
 $ nix-build example.nix
this derivation will be built:
  /nix/store/nn7d5p7f1kswi9b5nn7960k4vk6qsypn-example.drv
building '/nix/store/nn7d5p7f1kswi9b5nn7960k4vk6qsypn-example.drv'...
[resholve context] : invoking resholve with PWD=/private/tmp/nix-build-example.drv-0
[resholve context] RESHOLVE_LORE=/nix/store/8zd1vlfm9hsj4jbnw3c4xcpsqz23z37f-more-binlore
[resholve context] RESHOLVE_EXECER=cannot:/nix/store/djp8m01ix9v536bv4rzfiw3a20x36rvn-git-2.39.1/libexec/git-core/git-rev-parse
[resholve context] RESHOLVE_INPUTS=/nix/store/djp8m01ix9v536bv4rzfiw3a20x36rvn-git-2.39.1/libexec/git-core
[resholve context] RESHOLVE_INTERPRETER=/nix/store/1r1zhjpzpwr0m8w3di7n8phympxw2d3d-bash-5.2-p15/bin/bash
[resholve context] /nix/store/gsf38p2p71w850hahv4wdyyyg1aw6s7g-resholve-0.9.0/bin/resholve --overwrite /nix/store/ijxvz115yar89gm5cgcrd9fd576lymv0-example
Overwrote '/nix/store/ijxvz115yar89gm5cgcrd9fd576lymv0-example'
/nix/store/ijxvz115yar89gm5cgcrd9fd576lymv0-example

$ cat result
#!/nix/store/1r1zhjpzpwr0m8w3di7n8phympxw2d3d-bash-5.2-p15/bin/bash
/nix/store/djp8m01ix9v536bv4rzfiw3a20x36rvn-git-2.39.1/libexec/git-core/git-rev-parse HEAD

### resholve directives (auto-generated) ## format_version: 3
# resholve: keep /nix/store/djp8m01ix9v536bv4rzfiw3a20x36rvn-git-2.39.1/libexec/git-core/git-rev-parse
```
The API could debatably be improved here by implicitly adding `package/libexec/*/` to the path and generate/collect lore for those locations. (I'm not _certain_ that'd be an improvement; I'd probably need to census existing libexec directories and see if the stuff in them is likely to clash with the contents of other `package/bin/` directories...)
