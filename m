From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Mon, 18 Apr 2022 04:29:29 +0000
Message-ID: <169115.c1101084171@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1101084171
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin doesn't seem to have the same problem, haven't tried non-nixos linux.

darwin:
```
❯ where gh
/Users/zowoq/.nix-profile/bin/gh

❯ readlink $(where gh)
/nix/store/rxhd1s48v3cj84a8jr52ib571x1ba1yq-gh-2.8.0/bin/gh

❯ gh auth setup-git

❯ git config --get-all 'credential.https://github.com.helper'

!/Users/zowoq/.nix-profile/bin/gh auth git-credential
```
nixos:
```
❯ where gh
/run/current-system/sw/bin/gh

❯ readlink $(where gh)
/nix/store/wzcw36ilw07xh2yykfgrj8v8in50564g-gh-2.8.0/bin/gh

❯ gh auth setup-git

❯ git config --get-all 'credential.https://github.com.helper'

!/nix/store/wzcw36ilw07xh2yykfgrj8v8in50564g-gh-2.8.0/bin/gh auth git-credential
```

Allowing imperative configuration of gitconfig on nixos isn't something we should worry about anyway IMHO.
