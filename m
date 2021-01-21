From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Thu, 21 Jan 2021 09:57:40 +0000
Message-ID: <106759.c764519504@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-764519504
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a recent regression. `nix` used to cross-compile. I bisected this:

```
git bisect start
# good: [d897e8e0ebc50943d434fe54a1edae3e53669316] Merge pull request #108351 from LibreCybernetics/update-anbox
git bisect good d897e8e0ebc50943d434fe54a1edae3e53669316
# bad: [5153deedd88a911fd6548b5bedfd77119b8a31ba] Merge pull request #108909 from thiagokokada/libinput-by-device-type
git bisect bad 5153deedd88a911fd6548b5bedfd77119b8a31ba
# bad: [ffdefb66c0ebbc6f7492dc0763508867245ce934] Merge pull request #108966 from pstn/murmurPswitch
git bisect bad ffdefb66c0ebbc6f7492dc0763508867245ce934
# bad: [82115f0c4bf57fb5b1c8c322cd36e92f069fc124] Merge pull request #107958 from ztzg/x-16304-ubuntu-determinism
git bisect bad 82115f0c4bf57fb5b1c8c322cd36e92f069fc124
# bad: [0d880dbc889d3a6a8a00c6e4345581cee665ad7a] starboard: 0.7.1 -> 0.8.0
git bisect bad 0d880dbc889d3a6a8a00c6e4345581cee665ad7a
# bad: [4a7d5be0c98ae3ccfbb8feaa474902a3b190753b] Merge pull request #108468 from prusnak/openhmd
git bisect bad 4a7d5be0c98ae3ccfbb8feaa474902a3b190753b
# bad: [7aed38b8ab76bf326243711d257eafa76f15654f] Merge pull request #107547 from jerith666/openjdk-15
git bisect bad 7aed38b8ab76bf326243711d257eafa76f15654f
# good: [328040d127ff0e0a3f658b2a9fb08e81a082fef3] python3Packages.flask-socketio: enable tests
git bisect good 328040d127ff0e0a3f658b2a9fb08e81a082fef3
# bad: [a9a348e8f5367c5d39fbd1963431136c7973c89d] Merge pull request #108566 from fabaff/python-XXXio
git bisect bad a9a348e8f5367c5d39fbd1963431136c7973c89d
# bad: [de753c64f9d5c67a178fcea016bb9ac3df57a11c] hydraUnstable: patch to support nixUnstable 2.4pre20201205_a5d85d0
git bisect bad de753c64f9d5c67a178fcea016bb9ac3df57a11c
# skip: [d899420b3d0598976605004893f19e32140ecdaf] aws-c-io: init at 0.7.0
git bisect skip d899420b3d0598976605004893f19e32140ecdaf
# skip: [41fee267fd3fd095243c9d65a588a062e479bc99] aws-c-event-stream: 0.1.1 -> 0.2.6
git bisect skip 41fee267fd3fd095243c9d65a588a062e479bc99
# bad: [4cb0e9e1c48e30b3c566384872fd502effb933fc] nix: update aws-sdk-cpp TransferManager ContentEncoding patch for 1.8.113
git bisect bad 4cb0e9e1c48e30b3c566384872fd502effb933fc
# skip: [6bb19efc8200623d6b085a1e23b0e0a0a3e5fb53] aws-c-cal: init at 0.4.5
git bisect skip 6bb19efc8200623d6b085a1e23b0e0a0a3e5fb53
# skip: [b95a9663a0f865e3dcec4b6b5a3b148f947bacac] aws-checksums: 0.1.7 -> 0.1.10
git bisect skip b95a9663a0f865e3dcec4b6b5a3b148f947bacac
# skip: [09fdc4553bb894f3bef77bc3a1097fd38af94df5] s2n: init at 0.10.23
git bisect skip 09fdc4553bb894f3bef77bc3a1097fd38af94df5
# skip: [3619fa90651184f3f0aaeef8bb8ff2cf21827933] aws-c-common: 0.3.11 -> 0.4.63
git bisect skip 3619fa90651184f3f0aaeef8bb8ff2cf21827933
# skip: [ff3f5bb60c7f27c45832ae73eeacce931f77b625] aws-sdk-cpp: 1.7.90 -> 1.8.113
git bisect skip ff3f5bb60c7f27c45832ae73eeacce931f77b625
# only skipped commits left to test
# possible first bad commit: [4cb0e9e1c48e30b3c566384872fd502effb933fc] nix: update aws-sdk-cpp TransferManager ContentEncoding patch for 1.8.113
# possible first bad commit: [ff3f5bb60c7f27c45832ae73eeacce931f77b625] aws-sdk-cpp: 1.7.90 -> 1.8.113
# possible first bad commit: [41fee267fd3fd095243c9d65a588a062e479bc99] aws-c-event-stream: 0.1.1 -> 0.2.6
# possible first bad commit: [d899420b3d0598976605004893f19e32140ecdaf] aws-c-io: init at 0.7.0
# possible first bad commit: [6bb19efc8200623d6b085a1e23b0e0a0a3e5fb53] aws-c-cal: init at 0.4.5
# possible first bad commit: [09fdc4553bb894f3bef77bc3a1097fd38af94df5] s2n: init at 0.10.23
# possible first bad commit: [b95a9663a0f865e3dcec4b6b5a3b148f947bacac] aws-checksums: 0.1.7 -> 0.1.10
# possible first bad commit: [3619fa90651184f3f0aaeef8bb8ff2cf21827933] aws-c-common: 0.3.11 -> 0.4.63
```

This seems to have been caused by some of these aws changes not have been verified to work in cross, introduced in https://github.com/NixOS/nixpkgs/pull/107623.
