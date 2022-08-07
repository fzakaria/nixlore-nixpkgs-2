From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.10-nbclassic-0.4.3: npm unavailable
Date: Sun, 07 Aug 2022 19:06:46 +0000
Message-ID: <185028.c1207467473@nixpkgs.nixlore.dev>
In-Reply-To: <185028@nixpkgs.nixlore.dev>
References: <185028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185028#issuecomment-1207467473
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I tried to fix this using
```nix
     pythonPackageExtensions =
       prev.pythonPackageExtensions
       ++ [
         (pfinal: pprev: {
           nbclassic = pprev.nbclassic.overridePythonAttrs (old: {
             # see also https://github.com/NixOS/nixpkgs/issues/185028
             buildInputs =
               (
                 if old ? buildInputs
                 then old.buildInputs
                 else []
               )
               ++ [final.nodejs];
           });
         })
       ];
```
but it didn't work... idk why.
