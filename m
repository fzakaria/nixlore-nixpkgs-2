From: "LennartSpitzner" <LennartSpitzner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: populated, chowned directories with `nixpkgs.dockerTools.streamLayeredImage`
Date: Wed, 21 Sep 2022 12:19:48 +0000
Message-ID: <192240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192240
X-GitHub-Login: LennartSpitzner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I am trying to set up permissions inside a docker image created via nix, while using the "streaming" approach. I'd like to have a non-root user set up that has ownership of one directory with some files inside and permissions for `/tmp`. No documentation is available on how to use `nixpkgs.dockerTools.shadowSetup` + `chown`/`chmod` with `nixpkgs.dockerTools.streamLayeredImage`. It took me many failed attempts to figure something out:

- passing `shadowSetup` inside `extraCommands` runs into
    > nscd: Only root is allowed to use this option!
- passing `shadowSetup` in the plain `fakeRootCommands` has the same problem. The commands seem to be running as root, so I don't know what is going on.
- using `nonRootShadowSetup` as shown in https://github.com/NixOS/nixpkgs/blob/a0e390471362e27349abc1090197e09fe8c59d16/pkgs/build-support/docker/examples.nix#L504 works for setting up the users, but then where to put `chmod`/`chown` with which args? `chown myuser:myuser /home/myuser` fails silently.
- if the setup has the form
    ~~~~
    image = dockerTools.streamLayeredImage {
      …
      fromImage = dockerTools.buildImage {
        …
        runAsRoot = …shadowSetup…chown…chmod…;
      };
    }
    ~~~~
    this does not show any errors, and you end up with the user accounts, but the `chown`/`chmod` get overwritten.
- if the setup has the form
    ~~~~
    image = dockerTools.streamLayeredImage {
      …
      fromImage = dockerTools.buildImage {
        …
        runAsRoot = …shadowSetup…;
      };
      fakeRootCommands=''
        chown -R myuser:myuser ./home/myuser
      '';
    }
    ~~~~
    Then it finally works. Using the nonRootShadowSetup also works if combined with a similar `fakeRootCommands`.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual]] \[source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

Some related documentation is:

- https://discourse.nixos.org/t/how-to-run-chown-for-docker-image-built-with-streamlayeredimage-or-buildlayeredimage/11977 mentions `fakeRootCommands`
- https://github.com/NixOS/nixpkgs/blob/a0e390471362e27349abc1090197e09fe8c59d16/pkgs/build-support/docker/examples.nix#L504
- https://github.com/NixOS/nixpkgs/blob/master/doc/builders/images/dockertools.section.md#buildlayeredimage-ssec-pkgs-dockertools-buildlayeredimage mentions `fakeRootCommands` and hints that you are not in a chroot, but does not mention where `/home` is.
- https://github.com/NixOS/nixpkgs/pull/116749 which does have a nice example! Just copy it over to the proper docs :)

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

## Proposal

- [ ] Add some simple example of changing permissions to `/home/foo` via `fakeRootCommands`. Alternatively, change the default of `enableFakechroot` to `true`.. but that is breaking change :worried:
- [ ] How do the two approaches for setting up the user accounts compare: Either `shadowSetup` inside the `runAsRoot` of the `fromImage`; Or the `nonRootShadowSetup`? (Note this is all talking about `streamLayeredImage`).
- [ ] Mention that whatever you do in the `fromImage`'s `runAsRoot` might get overwritten later. You _can_ create an empty folder, assign permissions, and those will be kept. But if your `contents` put any files in the folder it'll reset permissions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192240
