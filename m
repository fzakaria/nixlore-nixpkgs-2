From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] systemd v250
Date: Mon, 13 Dec 2021 00:03:22 +0000
Message-ID: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Prepare the systemd upgrade to version 250.

Once the final release of systemd v250 has been made & our confidence in our packaging + system configuration is high enough *I will rebase thos onto staging* with the final version instead of the RC.


I intend to writ proper commit message for all the changes included in this WIP PR once I get to it.

Some of the changes are getting rid of rather old carried-forward bash scripts that patch various paths in the systemd expression. It turned out that a few of those are not required anymore, wouldn't match anything or were not actually catching all the cases. I've written a bit of check code for each of the cases (that we can now declare in Nix rather than Bash code) that ensures that we aren't trying to patch non-existing files or missing a newly introduced (obvious) case. This is in-line with how we deal with the shared libraries mechanism that I introduced some time ago.

As usual I've a jobset on my personal hydra instance for this PR: https://hydra.h4ck.space/jobset/nixpkgs/systemdv250-small (ipv6-only)
Instructions for the binary cache are on the front page of that instance.

The rough steps that still have to be taken are:

* [ ] Go through the changes and add / update option changes for
   * [ ] systemd itself
   * [ ] networkd
   * [ ] any other parts such as udev etc..
* [ ] build the small nixos test suite as initial smoke test (ongoing)
* [x] build the full nixos test suite
   * we do have a hydra jobset for this PR: https://hydra.nixos.org/jobset/nixos/systemd-250
* [ ] test on personal machines / servers as "canary deployments"
   * [X] tested GNOME on a notebook
   * [ ] tested on some server
* [ ] investigate / report systemd-boot issues with secure boot enabled. @andir & @NickCao did confirm this issue. Secure boot doesn't work with both our and the Arch binaries.

###### Things done


- Built on platform(s)
  - [X] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150491
base-commit: 4ea5a47297ecad656cd323c74f02b5fdb8ac794a
