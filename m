From: "TheRedHerring95" <TheRedHerring95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handbrake: Cannot load libnvidia-encode.so.1
Date: Thu, 13 Mar 2025 11:20:57 +0000
Message-ID: <244934.c2720906214@nixpkgs.nixlore.dev>
In-Reply-To: <244934@nixpkgs.nixlore.dev>
References: <244934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244934#issuecomment-2720906214
X-GitHub-Login: TheRedHerring95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azban Finally got a chance to test it tonight, and it gave the following error when running it.
```
error:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: A definition for option `environment.systemPackages."[definition 1-entry 46]"' is not of type `package'. Definition values:
       - In `/etc/nixos/configuration.nix': <function, args: {bashOptions?, checkPhase?, derivationArgs?, excludeShellChecks?, extraShellCheckFlags?, meta?, name, passthru?, runtimeEnv?, runtimeInputs?, text}>
```
I'm including it in my usual packages, so replacing `environment.systemPackages = [  (pkgs.` with `environment.systemPackages = with pkgs; [`. Is there a different way I need to be laying this out to accomodate this kind of addition? Adding it in it's entirety complains about `environment.systemPackages.pkgs` being set twice, so obviously I can't just do it that way.

I've been able to figure out most of the things I've attempted with NixOS with some trial and error, but this one I've not got enough of a starting point to the trialing beyond what I explained above with rearranging it to try fitting it within the existing pkgs list.
