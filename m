From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: enable bloat by default
Date: Wed, 28 Apr 2021 17:25:51 +0000
Message-ID: <121042.c828637871@nixpkgs.nixlore.dev>
In-Reply-To: <121042@nixpkgs.nixlore.dev>
References: <121042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121042#issuecomment-828637871
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alternative would be to reduce the number of tools disabled by `enableBloat = false`.  Upstream has a much less restrictive list of "huge" tools:
```python
# Set of tools considered "large" their installation size, or too niche in
# their target users.  To be easily excluded from installation if not
# specifically required.
# These are the names of the tools, not package names.
HUGE_TOOLS = {
    "ghc",
    "ocamlobjinfo",
    "llvm-bcanalyzer",
    "llvm-config",
    "llvm-dis",
    "ppudump",
    "javap",
    "ssconvert",
    "apktool",
    "apksigner",
    "pedump",
    "radare2",
    "dumpxsb",
}
```
