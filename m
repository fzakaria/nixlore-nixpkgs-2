From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ua-parser: fix hash
Date: Sat, 02 Jul 2022 06:45:04 +0000
Message-ID: <179865.c1172847446@nixpkgs.nixlore.dev>
In-Reply-To: <179865@nixpkgs.nixlore.dev>
References: <179865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179865#issuecomment-1172847446
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, if I run 
```
nix-prefetch-github --fetch-submodules --leave-dot-git ua-parser uap-python --rev 0.15.0
{
    "owner": "ua-parser",
    "repo": "uap-python",
    "rev": "c300922b2afe949bedf43a1ef964ededd268d68a",
    "sha256": "CwwVaToy5se5dZ4m1EHn8qgvprK82/Sgpos4lHedIUc=",
    "fetchSubmodules": true,
    "leaveDotGit": true,
    "deepClone": false
}

nix-prefetch-github --fetch-submodules --no-leave-dot-git ua-parser uap-python --rev 0.15.0
{
    "owner": "ua-parser",
    "repo": "uap-python",
    "rev": "c300922b2afe949bedf43a1ef964ededd268d68a",
    "sha256": "TtOj1ZL8+4T95AgF9ErvI+0W35WQ23snFhCyCbuRjxM=",
    "fetchSubmodules": true,
    "leaveDotGit": false,
    "deepClone": false
}
```

So when I choose to keep the `.git` directory, I get the old (non-working) hash. When removing the `.git` directory (which should the the default), I get the correct and working hash. So I guess the new hash is fine and does not point to any change in the source repo.
