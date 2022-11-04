From: "njaremko" <njaremko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby 2.x GC.enable_stats shouldn't be there
Date: Fri, 04 Nov 2022 02:25:39 +0000
Message-ID: <199444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199444
X-GitHub-Login: njaremko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Ruby 2.7's GC class seemingly supports a Ruby 1.x method for some reason. Which causes some libraries (`barnes` in this case) to run Ruby 1.x instrumentation code and crash.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p ruby_2_7`
2. `irb`
3. `GC.respond_to? :enable_stats`
4. `true`

Seems related to [this patch](https://github.com/skaes/rvm-patchsets/blob/master/patches/ruby/2.7.6/railsexpress/03-improve-gc-stats.patch)

### Expected behavior
A clear and concise description of what you expected to happen.

`GC.respond_to? :enable_stats` should return `false` for Ruby 2.7, it returning true causes Ruby libraries to try doing Ruby 1.x stuff and crash.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@vrthra @manveru @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.11 MiB unpacked):
  /nix/store/f9mkbv1zzw1mlii1vsrqfhmy7ig44ilv-nix-info
  /nix/store/fkkr66a6kxhs4jnp8i5w36hvq4rhq41p-DarwinTools-1
copying path '/nix/store/fkkr66a6kxhs4jnp8i5w36hvq4rhq41p-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/f9mkbv1zzw1mlii1vsrqfhmy7ig44ilv-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.1`
 - channels(njaremko): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199444
