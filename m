From: "mpapamanz" <mpapamanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FR: oci-containers.nix should fetch latest version of a container when :latest tag is selected
Date: Thu, 12 May 2022 21:33:58 +0000
Message-ID: <172765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172765
X-GitHub-Login: mpapamanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
oci-containers.nix allows to pull a docker image from a registry. Once pulled, though, it never tries to upgrade it

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set any image without tag or with the ever-changing tag :latest
2. Fetch the image
3. Wait a newer version of the image is released
4. run sudo nixos-rebuild switch --upgrade
5. The newer version of the image is not pulled, the old version is still running/untouched

### Expected behavior
The newer version of the image should be fetched/updated.

### Screenshots
n/a

### Additional context
[This](https://www.reddit.com/r/NixOS/comments/pu8uzj/updating_ocicontainers_on_rebuild/) redditor had the same issue and the consensus was "manually rotate the tag" that, effectively, makes autoupdates impossible (and a good way for keeping vulnerabilities around) 

### Notify maintainers
@benley @Gerschtli @zowoq 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.113, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337467.aa2f845096f"`
 - channels(marco): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172765
