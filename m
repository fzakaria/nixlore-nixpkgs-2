From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Thu, 03 Nov 2022 07:39:36 +0000
Message-ID: <186570.c1301738685@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1301738685
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

short answer: yes

long answer: file hashes are missing, so we still need to run `conan install` to fetch files
then we can hash the files in `~/.conan/data` or `$conan_cache`
```sh
cd $(mktemp -d)
git clone --depth 1 https://github.com/Ultimaker/Cura
cd Cura
nix-shell -p conan
conan --version # Conan version 1.49.0

# naive approach ...
conan lock create # ERROR: Specify the 'name' and the 'version'
conan lock create --version 0 # ERROR: Specify the 'name' and the 'version'
conan lock create conanfile.py
# ERROR: Error loading conanfile at '/tmp/tmp.hCLqFQpRRe/Cura/conanfile.py': 410: Gone. [Remote: bintray]

# conan install
# based on .github/workflows/cura-installer.yml
conan_cache=$(mktemp -d)
conan config set storage.download_cache=$conan_cache
conan profile new default --detect
conan remove "*" -f # drop cache
conan config install https://github.com/Ultimaker/conan-config.git
# generate cura_inst/conan_install_info.json
conan install conanfile.py --build=missing --update -if cura_inst -g VirtualPythonEnv -o cura:enterprise=false -o cura:staging=true --json "cura_inst/conan_install_info.json"
# /nix/store/2ispfz80kmwrsvwndxkxs56irn86h43p-bash-5.1-p16/bin/sh: line 1: cmake: command not found
# clipper/6.4.2: ERROR: Package '9559105bf27da09bb163021398de2f5474adca73' build failed

conan lock create # ERROR: Specify the 'name' and the 'version'
conan lock create conanfile.py
```
example from `conan.lock`
```json
{
   "42": {
    "ref": "cura_binary_data/5.3.0-alpha+testing_0@ultimaker/testing#4d64f788795ae6d2289a94b1405b854d",
    "options": "",
    "package_id": "4db1be536558d833e52e862fd84d64d75c2b3656",
    "prev": "33588c598a4adaaea572aec57c1246c4",
    "context": "host"
   },
```
`4d64f788795ae6d2289a94b1405b854d` is some MD5 hash, so its useless for nix

... translate to url + hash
```jsonc
// cat cura_inst/conan_install_info.json | jq | less
    {
      "recipe": {
        "id": "cura_binary_data/latest@ultimaker/testing",
        "downloaded": true,
        "exported": false,
        "error": null,
        "remote": "https://ultimaker.jfrog.io/artifactory/api/conan/cura-internal",
        "time": "2022-11-03T08:10:32.697655",
        "dependency": true,
        "name": "cura_binary_data",
        "version": "latest",
        "user": "ultimaker",
        "channel": "testing"
      },
      "packages": []
    },
```
`cura_binary_data` is hosted on [ultimaker.jfrog.io](https://ultimaker.jfrog.io/ui/repos/tree/General/cura-community-local/ultimaker/cura_binary_data/5.3.0-alpha+testing_1/testing/739884e2c70747fdf0218336bab92a2d/export/conanfile.py)

so the URLs look like
```
https://ultimaker.jfrog.io/artifactory/cura-community-local/ultimaker/cura_binary_data/5.3.0-alpha%2Btesting_1/testing/739884e2c70747fdf0218336bab92a2d/export/conan_export.tgz
https://ultimaker.jfrog.io/artifactory/cura-community-local/ultimaker/cura_binary_data/5.3.0-alpha%2Btesting_1/testing/739884e2c70747fdf0218336bab92a2d/export/conanfile.py
https://ultimaker.jfrog.io/artifactory/cura-community-local/ultimaker/cura_binary_data/5.3.0-alpha%2Btesting_1/testing/739884e2c70747fdf0218336bab92a2d/export/conanmanifest.txt
```
but we still need \*all\* the file hashes ...

or we use a fixed-output-derivation and hope that `$conan_cache` is deterministic

files in conan cache
```
( cd ~/.conan/data/cura_binary_data/latest/ultimaker/testing/ && find . -type f )
./export/conanfile.py
./export/conanmanifest.txt
./metadata.json
./metadata.json.lock
```
```jsonc
// cat ~/.conan/data/cura_binary_data/latest/ultimaker/testing/metadata.json | jq
{
  "recipe": {
    "revision": "9dd7d8d0f8d8cd9f75927a79f72cc8fc",
    "remote": "cura",
    "properties": {},
    "checksums": {
      "conanmanifest.txt": {
        "md5": "ceb79270efd4ec7fab19ba4eb104bc00",
        "sha1": "4103c848317c3928d67099b87ce95ea7a8a6af7c"
      },
      "conanfile.py": {
        "md5": "ae071ea730a8be6466690f36ba8352f6",
        "sha1": "300b20a01beb2ad21f060278290c6450c644d7db"
      }
    }
  },
  "packages": {}
}
```
other packages can have more/other files
```
conan_package.tgz
conaninfo.txt
conan_sources.tgz
```
