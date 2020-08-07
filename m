From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: add firefox-policies w/ patch
Date: Fri, 07 Aug 2020 22:20:28 +0000
Message-ID: <94898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94898
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Allows for enterprise policies `policies.json` to be specified on a pr.
profile basis, instead of pr. user/global. This could pose a security
rist IF NOT because it is already possible to do as it can be placed in
`/run/user/:uid`.

This is heavily for use in home-manager, where configuring on a pr.
profile basis is nice/needed. This is placed in nixpkgs, as we would
like to cache the `firefox-policies`, as it is quite heavy to compile
yourself each time.

There has been some questions regarding if this is a sane commit, regards to branding which was described here - https://github.com/NixOS/nixpkgs/issues/31843#issuecomment-346372756

I have asked Sylvestre in chat.mozilla.org and has said it is a `portability modification`.
![2020_08_07-15:04:11](https://user-images.githubusercontent.com/25955146/89692695-ae942200-d90c-11ea-9a94-d390696179a2.png)

Besides this, the legal department has said OK for it, if Sylvestre said OK.
```
Hi <removed>,

At a high-level that sounds okay though I would usually check-in with Sylvestre to make sure he is comfortable with that the changes really are very minor and don't impact the experience of the product (since I am a lawyer and not an engineer). Sounds like you were able to connect but let me know if you need anything further.

Best,
Daniel
```
The patch is fairly trivial in general, but I am unsure if it should be placed elsewhere?
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94898
base-commit: 533965957eaf8b7a23433ec178c09faa11a682a2
