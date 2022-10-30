From: "vsoch" <vsoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] caliper: init add 2.8.0
Date: Sun, 30 Oct 2022 21:36:50 +0000
Message-ID: <198721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721
X-GitHub-Login: vsoch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding LLNL/Caliper along with one required dependency, LLNL/Adiak (v0.2.2).

This is the first day I've tried developing a Nix package, so I apologize in advance for any oversights. I would like to add Caliper, and along the way I discovered that adiak would be needed as well. For the time being I'm limited to installing on Linux (the most common install I believe) and I've added most variants that are currently supported in Nixpkgs! I held off adding variants for niche software that is only needed by a very small set of specialized users.

For context, I work at a national lab, and am looking for streamlined ways to build developer environments in containers! I've been very impressed with Nix (the nixery! devbox that uses it!) and I'm hoping contributing packages that are typically for the HPC community can be relatively easy and something I can continue doing. I started this morning knowing absolutely nothing, and this really wasn't so bad! I wish I had tried a little earlier in my daily strugglebus with installing some of our software. :laughing:

Thank you!

Signed-off-by: Vanessasaurus <814322+vsoch@users.noreply.github.com>

###### Description of changes

Addition of Caliper:
- https://github.com/llNL/caliper: A library used by other tools for performance metrics

Addition of Adiak:
- https://github.com/llNL/adiak: Also a library, the metadata portion of caliper above!

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

(For the above, I'm currently just starting with Linux support for containerization, I don't anticipate anyone using other OS will want to use nix, at least for the time being!)

I also want to ask about testing since it says "as applicable" - I was able to do a build for each of the packages - is that sufficient and is it automatically done here? What is the expectation for tests? If they are required, qhat is a good example of a minimal test? There are a lot of options, and I'd definitely appreciate guidance for this particular case. Thank you!

- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage) - I tried running this but it didn't work in GitHub codespaces, not sure if others have hit this?
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`) (no binary files, these are libs)

Should a release node be added for these, or is that just NixOS changes?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/198721
base-commit: c98d1bdee64aef7922f83ac5b1fe8bf584ff231c
