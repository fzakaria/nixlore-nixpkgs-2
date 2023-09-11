From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Mon, 11 Sep 2023 13:26:11 +0000
Message-ID: <252045.c1713881494@nixpkgs.nixlore.dev>
In-Reply-To: <252045@nixpkgs.nixlore.dev>
References: <252045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252045#issuecomment-1713881494
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the latest coreboot upgrade in #251110 broke it again

```
$ git bisect log
# bad: [4a76638020344ae8a9f061856431182179ab0d28] Merge pull request #253561 from kashw2/juce
# good: [db9208ab987cdeeedf78ad9b4cf3c55f5ebd269b] Merge pull request #254017 from cyber-murmel/klipper-cross
git bisect start '--first-parent' '4a76638020344ae8a9f061856431182179ab0d28' 'db9208ab987cdeeedf78ad9b4cf3c55f5ebd269b'
# good: [b37283985bf2d755aeb3ddba399021f65b68758b] jujutsu: 0.8.0 -> 0.9.0
git bisect good b37283985bf2d755aeb3ddba399021f65b68758b
# good: [e167fca5dd447201af3b27c11a95586af90a45d1] Merge pull request #254092 from fabaff/pymodbus-bump
git bisect good e167fca5dd447201af3b27c11a95586af90a45d1
# good: [211a86d6c3b595d4f43e60be077599130f3053a8] Merge pull request #253891 from r-ryantm/auto-update/python310Packages.transmission-rpc
git bisect good 211a86d6c3b595d4f43e60be077599130f3053a8
# bad: [8fefdd4a1a4aea963bb89593125718ddf82e083d] Merge pull request #254127 from r-ryantm/auto-update/tageditor
git bisect bad 8fefdd4a1a4aea963bb89593125718ddf82e083d
# good: [2caef90449f6b10e8f169ef2b41f619c80383824] Merge pull request #254106 from 999eagle/update/openssl
git bisect good 2caef90449f6b10e8f169ef2b41f619c80383824
# good: [cb87184c7e32880ca8a20b59a58956cfc3391602] Merge pull request #254177 from r-ryantm/auto-update/igv
git bisect good cb87184c7e32880ca8a20b59a58956cfc3391602
# bad: [be6408699e598ea127c6a1a6da74ed27e95b819d] Merge pull request #251110 from jmbaur/coreboot-utils-update
git bisect bad be6408699e598ea127c6a1a6da74ed27e95b819d
# first bad commit: [be6408699e598ea127c6a1a6da74ed27e95b819d] Merge pull request #251110 from jmbaur/coreboot-utils-update
```
