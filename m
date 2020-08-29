From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 29 Aug 2020 10:20:02 +0000
Message-ID: <94862.c683270097@nixpkgs.nixlore.dev>
In-Reply-To: <94862@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#issuecomment-683270097
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a weird issue that I hope that you guys can help with, my nix-fu is way too rusty and basic to find the cause of this. With the module in the current state and the following config:
```
packetbeat = {
  enable = true;
  package = pkgs.packetbeat7;
  settings = {
    name = config.networking.hostName;
    packetbeat = {
      interfaces = {
        device = "ens3";
        type = "af_packet";
        ignore_outgoing = true;
      };
      protocols = {
        tls = {
          ports = [ 443 993 995 5223 8443 8883 9243 ];
          send_certificates = true;
          include_raw_certificates = false;
          include_detailed_fields = true;
          fingerprints = [ "md5" "sha1" "sha256" ];
        };
      };
    };
    output = {
      file = {
        path = "/var/log/packetbeat";
        filename = "packetbeat.log";
        rotate_every_kb = 102400;
        number_of_files = 20;
      };
    };
    fields = {
      env = "utility";
    };
    processors = [ "add_host_metadata: ~" ];
   };
 };
```

The error I get when I try to deploy the config is:
```
building all machine configurations...
error: value is a string while a set was expected, at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:262:25
(use '--show-trace' to show detailed location information)
```

The traceback isn't all to useful for me, but maybe it is for you, I think its whining about something with the ExecStart value, but that is supposed to be a string, isnt' it?
Here's the traceback:
```
building all machine configurations...
error: while evaluating the attribute 'buildCommand' of the derivation 'nixops-machines' at /home/lejonet/sources/builddirs/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating anonymous function at /nix/store/2piclzh8d93h9rfnwzjps4a31q0z07r4-nixops-1.7/share/nix/nixops/eval-machine-info.nix:371:46, called from undefined position:
while evaluating the attribute 'config.system.build.toplevel' at /home/lejonet/sources/builddirs/nixpkgs/nixos/modules/system/activation/top-level.nix:275:5:
while evaluating 'foldr' at /home/lejonet/sources/builddirs/nixpkgs/lib/lists.nix:52:20, called from /home/lejonet/sources/builddirs/nixpkgs/nixos/modules/system/activation/top-level.nix:139:12:
while evaluating 'fold'' at /home/lejonet/sources/builddirs/nixpkgs/lib/lists.nix:55:15, called from /home/lejonet/sources/builddirs/nixpkgs/lib/lists.nix:59:8:
while evaluating 'showWarnings' at /home/lejonet/sources/builddirs/nixpkgs/lib/trivial.nix:302:28, called from /home/lejonet/sources/builddirs/nixpkgs/nixos/modules/system/activation/top-level.nix:136:10:
while evaluating 'foldr' at /home/lejonet/sources/builddirs/nixpkgs/lib/lists.nix:52:20, called from /home/lejonet/sources/builddirs/nixpkgs/lib/trivial.nix:302:33:
while evaluating 'fold'' at /home/lejonet/sources/builddirs/nixpkgs/lib/lists.nix:55:15, called from /home/lejonet/sources/builddirs/nixpkgs/lib/lists.nix:59:8:
while evaluating the attribute 'warnings' at undefined position:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `warnings':
while evaluating the attribute 'mergedValue' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:411:5:
while evaluating the attribute 'values' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:505:7:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:391:28, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:391:17:
while evaluating 'dischargeProperties' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:464:25, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:392:62:
while evaluating the attribute 'value' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:277:44:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/nixos/modules/system/boot/systemd.nix:824:51, called from /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:234:16:
while evaluating 'optional' at /home/lejonet/sources/builddirs/nixpkgs/lib/lists.nix:254:20, called from /home/lejonet/sources/builddirs/nixpkgs/nixos/modules/system/boot/systemd.nix:825:7:
while evaluating the attribute 'serviceConfig.Type' at undefined position:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:379:9:
while evaluating the option `systemd.services.packetbeat.serviceConfig':
while evaluating the attribute 'mergedValue' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:411:5:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:413:22, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:413:9:
while evaluating 'merge' at /home/lejonet/sources/builddirs/nixpkgs/lib/types.nix:292:20, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:416:12:
while evaluating 'filterAttrs' at /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:124:23, called from /home/lejonet/sources/builddirs/nixpkgs/lib/types.nix:293:35:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:125:29, called from /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:125:18:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/types.nix:293:51, called from /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:125:62:
while evaluating the attribute 'ExecStart' at /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:344:7:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/types.nix:293:86, called from /home/lejonet/sources/builddirs/nixpkgs/lib/attrsets.nix:344:15:
while evaluating the attribute 'optionalValue' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:424:5:
while evaluating the attribute 'values' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:405:9:
while evaluating the attribute 'values' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:505:7:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:391:28, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:391:17:
while evaluating 'dischargeProperties' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:464:25, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:392:62:
while evaluating the attribute 'value' at /home/lejonet/sources/builddirs/nixpkgs/lib/types.nix:297:60:
while evaluating the attribute 'value' of the derivation 'packetbeat.yml' at /home/lejonet/sources/builddirs/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating 'isType' at /home/lejonet/sources/builddirs/nixpkgs/lib/types.nix:14:18, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:85:14:
while evaluating the attribute '_type' at undefined position:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:280:39, called from undefined position:
while evaluating 'mergeModules'' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:237:36, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:298:13:
while evaluating 'flip' at /home/lejonet/sources/builddirs/nixpkgs/lib/trivial.nix:138:16, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:280:6:
while evaluating 'byName' at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:260:25, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:268:21:
while evaluating anonymous function at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:261:22, called from /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:261:9:
value is a string while a set was expected, at /home/lejonet/sources/builddirs/nixpkgs/lib/modules.nix:262:25
```
