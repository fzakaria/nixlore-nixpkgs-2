From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Paperless-ng cannot add documents
Date: Thu, 19 Aug 2021 13:55:19 +0000
Message-ID: <134802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134802
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Whenever I try to add a document using the web ui, it uploads and then waits forever to finish processing. Looking at the log in the same UI, I see the following lines:

```console
...
[2021-08-19 15:24:37,558] [ERROR] [paperless.consumer] Cannot consume /tmp/paperless/paperless-upload-41faim54: File not found.
[2021-08-19 15:46:09,759] [ERROR] [paperless.consumer] Cannot consume /tmp/paperless/paperless-upload-b4jpxtsc: File not found.
...
```

And when doing `systemctl status paperless-ng-server.service` I see that it fails with `documents.consumer.ConsumerError: 2021-07.pdf: Cannot consume /tmp/paperless/paperless-upload-b4jpxtsc: File not found.`.

This is clearly due to the `privateTmp = true` in the services, instead we should share `/tmp` between the `paperless-ng-web` and `paperless-ng-server` services (and potentially the `consumer` too?).


### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.paperless-ng.enable = true;`
2. upload a document
3. wait forever

### Expected behavior

The document should upload and finish processing correctly, being readable accross services.

### Notify maintainers

@Flakebi @erikarvstedt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.94, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(ambroisie): `""`
 - channels(root): `"nixos-21.11pre293089.1c2986bbb80"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
- paperless-ng
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134802
