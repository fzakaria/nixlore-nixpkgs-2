From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: retroshare
Date: Fri, 31 Mar 2023 23:46:05 +0000
Message-ID: <224146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224146
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build retroshare

### Build log
```
retroshare> util/rsdir.cc: In function 'bool RsDirUtil::splitDirFromFile(const std::string&, std::string&, std::string&)':
retroshare>   110 |         if(i == full_path.size()-1)     // '/' not found!
retroshare>       |            ~~^~~~~~~~~~~~~~~~~~~~~
retroshare> util/rsdir.cc: In function 'bool RsDirUtil::moveFile(const std::string&, const std::string&)':
retroshare> util/rsdir.cc:280:38: error: 'create_directories' is not a member of 'std::filesystem'
retroshare>   280 |                 if(!std::filesystem::create_directories(dest_dir))
retroshare>       |                                      ^~~~~~~~~~~~~~~~~~

```
### Notify maintainers

@StijnDW @Stekke

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre469092.9a6aabc4740`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(aroun): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224146
