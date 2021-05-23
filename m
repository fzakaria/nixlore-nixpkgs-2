From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Sun, 23 May 2021 17:52:46 +0000
Message-ID: <124181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for software defined radio (SDR) devices by SDRPlay.
SDRPlay provides an unfree binary library and api-service as well
as a MIT licensed adapter library for SoapySDR for integration
with many popular SDR applications.

###### Motivation for this change

I own a RSP1A SDR, set it up under NixOS and would like to share the necessary expressions.

###### Notes

 - This is my first new package and my first module for NixOS. So my experience on "how it should be done" is limited :smile: I think it would good to have this reviewed by some experienced. I'm happy to learn and apply recommended changes.
 - I'm not 100% sure about the sdrplay lib/api-service license:
   - As it's packaged within some [run-binary](https://www.sdrplay.com/software/SDRplay_RSP_API-Linux-3.07.1.run) I posted a copy of it [here](https://gist.github.com/pmenke-de/48009d91317a449042867f4def544e46).
   - It mentions, that »You may reproduce and distribute copies of the Product in any medium, without modifications, in Object form [...]«, but under conditions that (as far as I understand) the license text must somehow be "given" to the user.
   - As I'm not qualified to correctly interpret this, I set the `meta.license` to `unfree`. Maybe a case could be made for `unfreeRedistributable`.
 - [soapysdr-sdrplay3](https://github.com/pothosware/SoapySDRPlay3) doesn't have any releases or tags on github, what is the appropriate `version` attribute in this case? For now i've arbitrarily chosen `0.0.1`. 
 - @lasandell in #60337 you mentioned »working on support for SDRPlay«. Maybe this PR is interesting / relevant to you as well.


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Manually tested SDR functionality with Gqrx and RSP1A hardware.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124181
base-commit: b2f86e66629d1d05a7da7dfff5bf18353bf7968e
