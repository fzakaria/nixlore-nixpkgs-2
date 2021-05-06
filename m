From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/services/jenkins: Introduce declarative credentials management
Date: Thu, 06 May 2021 21:49:29 +0000
Message-ID: <121958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121958
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>

###### Motivation for this change

Allow declarative management of credentials for Jenkins!
Depends on #121841 (I included its commits in this PR for the `.credentials` option to be reviewable - work).

There is a plugin to manage credentials: https://plugins.jenkins.io/credentials/. Useful to get stuff from SCMs, sign releases, and so on.

This my first "real" contribution to the `nixos/modules` side of things.
In particular, I took a very naive approach regarding the management of "secrets", which might be insecure:
  - Created credentials content lies in a file `/var/lib/jenkins/credentials/<ID>/credentials.xml`
  (However, the `jenkins` user already has means to read/write the content of credentials through the API anyway - i.e. I don't think this is effectively widening the attack surface.);
  - I am not too sure how much of it is put into the `/nix/store` either.

Also, as is, here are known limitations:
  - It only manages credentials for the system user (`jenkins` by default);
  - It only manages credentials for the "(global)" scope;
  - It only manages Username / Password credentials (but not other [credentials types](https://github.com/jenkinsci/credentials-plugin/blob/master/docs/user.adoc#credentials-types));
  - It relies on the https://plugins.jenkins.io/credentials/ plugin to be installed, but as [jenkinsPlugins2nix](https://search.nixos.org/packages?channel=20.09&show=haskellPackages.jenkinsPlugins2nix&from=0&size=50&sort=relevance&query=jenkinsPlugins2nix) is broken, I did not know how to add it to the configuration...

I had to start somewhere, and because it's somewhat my first time in this area of the repo, I was not shooting for a "perfect" solution.

Feedback appreciated! :pray:

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
Signed-off-by: Pamplemousse <xav.maso@gmail.com>

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121958
base-commit: 302d7c656544e35d0e53edbf40197d895428109d
