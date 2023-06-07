From: "j0lol" <j0lol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Wed, 07 Jun 2023 17:22:59 +0000
Message-ID: <209203.c1581233534@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1581233534
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm personally maintaining the appimage version of this package on my personal package repo (`notesnook-appimage`): https://codeberg.org/j0/jopkgs. I also have a work-in-progress from-source package there (`notesnook`, mostly from the package from lily above), but I'm not sure how to make it build yet.

Ideally the package that gets into nixpkgs should be building from source instead of repackaging the appimage...

Here's the log:
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/wrd0mi4acydqy27kgwwy38iw08m7k6xl-source
source root is source/apps/web
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
[..................] \ idealTree: timing arborist:ctor Completed in 1ms^M[..................] - idealTree:web: sill idealTree buildDeps^M[#########.........] - idealTree:desktop: timing idealTree:node_modules/@ <SNIP>
npm ERR! syscall getaddrinfo
npm ERR! errno EAI_AGAIN
npm ERR! request to https://registry.npmjs.org/diary failed, reason: getaddrinfo EAI_AGAIN registry.npmjs.org

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2023-06-07T17_08_08_280Z-debug-0.log
/nix/store/0swa08bbslxc9wbfixbcd196aa1117lx-stdenv-linux/setup: line 134: pop_var_context: head of shell_variables not a function context
```
The "complete log of this run" is completely empty.
