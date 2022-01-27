From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Thu, 27 Jan 2022 18:32:37 +0000
Message-ID: <139075.c1023523898@nixpkgs.nixlore.dev>
In-Reply-To: <139075@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1023523898
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change `nix.buildMachines`, which I did not change at all, is apparently failing.

```
error: value is a string while a list was expected

       at /etc/nixos/nixpkgs/nixos/modules/services/misc/nix-daemon.nix:676:14:

          675|           (machine:
          676|             (concatStringsSep " " [
             |              ^
          677|               "${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"

       … while evaluating anonymous lambda

       at /etc/nixos/nixpkgs/nixos/modules/services/misc/nix-daemon.nix:675:12:

          674|         concatMapStrings
          675|           (machine:
             |            ^
          676|             (concatStringsSep " " [

       … from call site

       … while evaluating 'concatMapStrings'
```
