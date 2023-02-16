From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: include meta.inputLicenses and meta.outputLicenses
Date: Thu, 16 Feb 2023 01:34:30 +0000
Message-ID: <216571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216571
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Sometimes, the license of a source code is distinct from the license of its output artifacts.

The example that comes to my mind is aegisub, whose source code is BSD but it links with GPLed libraries.

Therefore, I would suggest the inclusion of two attributes:

```
   meta = {
       inputLicenses = [ lib.licenses.bsd2 ];
       outputLicenses = [ lib.licenses.gpl3Plus ];
   }
```

The current `meta.licenses` can be deprecated and/or be an alias for both (when they are equal).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216571
