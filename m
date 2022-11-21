From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mastodon regularly crashes with "rb_vm_insn_addr2insn: invalid insn address"
Date: Mon, 21 Nov 2022 17:14:17 +0000
Message-ID: <202215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202215
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The mastodon puma service frequently crashes with an error message like this:
```
Nov 21 18:05:24 manuelbaerenz puma[1018998]: /nix/store/1m8li3dkfj33kk4xhx6bhjbqi6y9bq6x-mastodon-gems-4.0.2/lib/ruby/gems/3.0.0/gems/sanitize-6.0.0/lib/sanitize.rb:204: [BUG] rb_vm_insn_addr2insn: invalid insn address: 0x00007f0646b56e20
Nov 21 18:05:27 manuelbaerenz puma[1018976]: /nix/store/1m8li3dkfj33kk4xhx6bhjbqi6y9bq6x-mastodon-gems-4.0.2/lib/ruby/gems/3.0.0/gems/activesupport-6.1.7/lib/active_support/core_ext/hash/indifferent_access.rb:10: [BUG] rb_vm_insn_addr2insn: invalid insn address: 0x00007f0646b56e20
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.mastodon.enable = true;`
2. `journalctl | grep BUG`
3. See lines as described above

### Additional context

This is probably an internal ruby bug, but since I didn't find it discussed anywhere else, I'm suspecting that it might be related to nixos in some way. I reported it upstream: https://bugs.ruby-lang.org/issues/19140

I'm wondering whether any other ruby applications on recent nixos-unstable run into that problem.

I'd expect that anyone running a Mastodon instance from 4.0.2 upwards with some regular load should experience these crashes. If not, I'm very puzzled.

### Notify maintainers

CC @erictapen @happy-river @Izorkin

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.72, NixOS, 22.11 (Raccoon), 22.11.20221121.7da50a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k903flv5a8fj32mh4k0qkhmg1xjhs2g1-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202215
