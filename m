From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apcupsd: apcaccess does not respect config from services.apcupsd
Date: Thu, 29 Dec 2022 08:18:01 +0000
Message-ID: <208204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208204
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As per the title,
When enabling `apcupsd` via `services.apcupsd`, the `apcaccess` it includes in the PATH does not respect the configuration file it uses to run the daemon.
This becomes problematic when trying to restrict the interfaces on which the NIS server is listening, because `apcaccess` may no longer properly be able to access the server running on the local machine without explicitly providing the host information. (Normally it is read from the configuration file.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.apcupsd.enable = true;`
2. `services.apcupsd.configText = "NISIP some.ip.address.here";`
3. Run `apcaccess`
4. Observe the resulting error: `Error contacting apcupsd @ localhost:3551: Connection refused`

### Expected behavior
`apcaccess` should be able to read from the configuration file generated from the service, and behave accordingly.

### Additional context
This could likely be solved by having the service install a wrapper which adds `-f [config file]` into the options when running.

### Notify maintainers
@bjornfor 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.0, NixOS, 23.05 (Stoat), 23.05.20221218.04f574a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Can provide flake locks if necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208204
