From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Beat singularity-tools up to shape
Date: Thu, 16 Jun 2022 17:58:48 +0000
Message-ID: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I intend to start using nixpkgs' `singularity-tools` for hpc applications.
What follows is a list of hindrances and minor annoyances that I've immediately encountered.
The list is mostly for myself: I'm opening the issue to make this visible and maybe motivate people to voice ideas and comments.
Cf. this read on [singularity with Nix](https://discourse.nixos.org/t/nice-read-about-nix-being-used-with-singularity-containers/8973) for more inspiration

- [ ] VM-free image builds: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-2263349565
- [ ] Singularity needs patching to make images reproducible: https://github.com/NixOS/nixpkgs/issues/279250
  - [ ] `mkfs` generates random `UUID`s
  - [ ] SIF metadata (information about the builder, timestamps)
- [ ] Give users control over `contents`, in particular allow to remove `bash`: currently including `bash` manually results in  `singularity-tools.buildImage` throwing [obscure errors](https://github.com/NixOS/nixpkgs/issues/78743)

- [ ] Annoyance: we can compute `diskSize` from the built `contents` instead of choosing an arbitrary constant
- [ ] Hindrance: failing to pack any cuda-enabled dependencies. The error says: `... Cannot allocate memory`. My `/tmp` is on disk, and I don't seem to be running out of RAM, so this message might be just another version of "not enough space left on (squashfs) device"
- [ ] Hindrance: `buildImage` interface doesn't expose
  - Environment variables (or any other metadata, like `apphelp`)
  - Services ("container instances")
- [ ] ...
- [x] Get this merged: https://github.com/NixOS/nixpkgs/pull/158486

CC (possibly interested) @ShamrockLee @jbedo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177908
