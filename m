From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsh completions of systemPackages are not in fpath?
Date: Fri, 13 May 2022 19:32:02 +0000
Message-ID: <172915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172915
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Completions are in `/run/current-system/sw/share/zsh/site-functions`, and are seemingly not loaded by zsh by default:
```
 » zsh -fvx -c 'echo $fpath'
echo $fpath
+zsh:1> echo /nix/store/d5fhdr2pd3xz30ww2cykd06va6nm8yzz-zsh-5.8.1/share/zsh/5.8.1/functions
/nix/store/d5fhdr2pd3xz30ww2cykd06va6nm8yzz-zsh-5.8.1/share/zsh/5.8.1/functions
```
Indeed the completions for things in there do not work on my config.

This might be related to #105160 insofar as it disables the site completions directory, which I think is incorrect: there is indeed supposed to be a site completion directory, just not where it is by default.

### Steps To Reproduce

See above.

### Expected behavior

I think the completions added by extra systemPackages that use installShellCompletion should be in fpath by default.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.5, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/store/4hwpsjcdsrvxjibhys9n326agch5a4rd-nixpkgs-src`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172915
