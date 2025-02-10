From: "gro-david" <gro-david@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MCreator
Date: Mon, 10 Feb 2025 06:05:36 +0000
Message-ID: <147479.c2646997695@nixpkgs.nixlore.dev>
In-Reply-To: <147479@nixpkgs.nixlore.dev>
References: <147479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147479#issuecomment-2646997695
X-GitHub-Login: gro-david
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dzoidbrg Did the flake that @MathiasSven provided work for you? For me it does not seem to even install, I opened an issue in his repo, but maybe you could help. This is the output:
```
warning: not writing modified lock file of flake 'github:MathiasSven/MCreatorFlake':
• Added input 'mcreator-releases':
    'https://api.github.com/repos/MCreator/MCreator/releases?narHash=sha256-jcM73K/kOXXP7ZKrIx6GZVRhccnB8LCIJV6NXsdvwMQ%3D'
• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/a79cfe0ebd24952b580b1cf08cd906354996d547?narHash=sha256-mIvECo/NNdJJ/bXjNqIh8yeoSjVLAuDuTUzAo7dzs8Y%3D' (2025-02-08)
error:
       … in the left operand of the update (//) operator
         at /nix/store/igbfwr2gq5v3yplh8v48d0p77m7000cc-source/flake.nix:114:55:
          113|             mcreatorFromVersion (mostUptoDateFor base version).mcversion;
          114|         }) (allVersionsFromBase base)) baseVersions)) // {
             |                                                       ^
          115|           default = mcreatorFromVersion mostUptoDateForgeAny;

       … while evaluating a branch condition
         at /nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source/lib/attrsets.nix:1502:5:
         1501|     in
         1502|     if list == [ ] then
             |     ^
         1503|       # Calling binaryMerge as below would not satisfy its invariant

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a list but found null: null
```
