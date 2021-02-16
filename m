From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] postrunner: init at 1.0.5
Date: Tue, 16 Feb 2021 15:10:58 +0000
Message-ID: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add a ruby gem I use for importing FIT data after jogging

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I am puzzled, that testing it locally does not work, as show by
```export NIXPKGS=/opt/src/nixpkgs
nix-build $NIXPKGS -A postrunner
/nix/store/hir9dlqwcxzliakqwzvvmvmn1hhwvk3a-postrunner-1.0.4
result/bin/postrunner --version
Traceback (most recent call last):
9: from result/bin/postrunner:18:in `<main>'
8: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'
7: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'
6: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'
5: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'
4: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'
3: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'
2: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'
1: from /nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'
/nix/store/iwxp1n2manz98yrkznqmpfvq07h4nax6-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find bindata-2.4.8 in any of the sources (Bundler::GemNotFound)
```
Running the tests via `nix-build nixos/tests/postrunner.nix` shows not problem.
But this is the same with gollum (another ruby gem) I tested with.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113317
base-commit: 87900e8a7d1e1a40aac879a5be2379dd5282ba3d
