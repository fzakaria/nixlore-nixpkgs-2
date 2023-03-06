From: "DonPavlov" <DonPavlov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-channel --update unable to fetch behind company ssl certificate mitm
Date: Mon, 06 Mar 2023 16:32:41 +0000
Message-ID: <219851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219851
X-GitHub-Login: DonPavlov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am unable to pull nix-channel updates and fetch home mananger behind my companies ssl certificate server.
Getting the following output:
```
sudo nix-channel --update
warning: error: unable to download 'https://github.com/nix-community/home-manager/archive/release-22.11.tar.gz': SSL connect error (35); retrying in 254 ms
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. I have added my company pem certificates using:
    security.pki.certificateFiles = ["${pkgs.cacert}/etc/ssl/certs/custom.crt"];
2. add home-manager channel
3. update nix-channels and get an error
4. additionally adding the cert using
```
export NIX_SSL_CERT_FILE=/etc/ssl/certs/custom.crt
```
5. Run curl test 
```
curl -L https://nixos.org/nix/install | sh
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (35) error:16000069:STORE routines::unregistered scheme
```
### Expected behavior
curl and nix-channel respect the custom.crt file and update as expected.


### Notify maintainers

@worldofpeace
@schnusch
@figsoda 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.95, NixOS, 22.11 (Raccoon), 22.11.2780.8bd260eb578`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219851
