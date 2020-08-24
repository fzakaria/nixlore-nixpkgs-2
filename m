From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Mon, 24 Aug 2020 18:44:43 +0000
Message-ID: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
One of the main features of musicbrainz picard is being able to identify music. But this feature is not working in picard-2.3.2 because the required `fpcalc` binary cannot be found.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p picard --run picard`
2. add a music file
3. Click on "Scan"
4. See the following error message in the terminal: `E: 20:24:35,435 /nix/store/ji2f4gx9d3l68c46z72rak7lgfcg8vzp-picard-2.3.2/lib/python3.8/site-packages/picard/acoustid/__init__._on_fpcalc_error:208: Fingerprint calculator failed error = execvp: No such file or directory (0)`

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.2819.f0924dbf552 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2819.f0924dbf552, home-manager-20.03, nixos-unstable-20.09pre235279.5717d9d2f7c"`
 - channels(user): `"home-manager-20.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: picard
# a list of nixos modules affected by the problem
module:
```
pinging @ehmry as the maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96199
