From: "kciredor" <kciredor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: User management: passwordFile does not work as advertised on current stable NixOS
Date: Tue, 30 Nov 2021 18:49:07 +0000
Message-ID: <148044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148044
X-GitHub-Login: kciredor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using users.users.<user>.passwordFile = "path/to/textfile/containing/hashed/password"; does not work as advertised, I'm unable to login.

Using a workaround with hashedPassword sourced from the same file does work and results in a system I can login to.

### Steps To Reproduce
Bootstrapping a new system with NixOS and having a configuration.nix containing:
```
users = {
  mutableUsers = false;

  users.kciredor = {
    isNormalUser = true;
    passwordFile = "/path/to/password.txt";
  };
};
```
Followed by running `nixos-install`, results in a system I cannot log in to.

Working around the issue by replacing passwordFile with hashedPassword like this does work:
```
users = {
  mutableUsers = false;

  users.kciredor = {
    isNormalUser = true;
    hashedPassword = lib.strings.fileContents path/to/password.txt;
  };
};
```
Please note that both approaches use the exact same password input file.

Looking into https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/config/users-groups.nix#L247 I'm confident that passwordFile should contain a hash and not a plaintext password.

I've created the hashed password using `mkpasswd -m sha-512 | tr -d '\n' > password.txt` (which also strips the trailing linebreak unfortunately produced by mkpasswd, as can be verified by a hex dump).

### Notify maintainers
Could not find any maintainers listed so I'm tagging the most recent committers to users-groups.nix:
@alyssais @symphorien, @dnr, @ncfavier, @infinisil

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev
copying path '/nix/store/1bpw671p7r93sp3sbdxq9ly6h4npx5ff-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.05.4394.2553aee74fe (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.05, nixos-21.05.4394.2553aee74fe, nixos-unstable-22.05pre334685.8a308775674"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148044
