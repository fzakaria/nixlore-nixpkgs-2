From: "anton-dessiatov" <anton-dessiatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: fix missing assets
Date: Thu, 12 Oct 2023 17:08:52 +0000
Message-ID: <260712.c1760025834@nixpkgs.nixlore.dev>
In-Reply-To: <260712@nixpkgs.nixlore.dev>
References: <260712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260712#issuecomment-1760025834
X-GitHub-Login: anton-dessiatov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgillich, might be that your local copy of `nixpkgs` that you are using to run `nixpkgs-review` is either outdated or has some local changes that are conflicting with up-to-date nixpkgs master. FWIW, here is a log from my local system:

Log
<pre>
❯ git rev-parse HEAD
4ac7478538e7b9a5a565d5cc533ba1d94457c903
❯ nixpkgs-review pr 260712
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/260712/head:refs/nixpkgs-review/1
$ git worktree add /home/anton/.cache/nixpkgs-review/pr-260712-1/nixpkgs 33d223f587af3504cbeb5f53e6bfc3b627c1853e
Preparing worktree (detached HEAD 33d223f587af)
Updating files: 100% (37552/37552), done.
HEAD is now at 33d223f587af Merge pull request #259466 from wegank/darktable-darwin
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/anton/.cache/nixpkgs-review/pr-260712-1/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff e2e3f9d95165677c549b51eb74420de450647c16
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f /home/anton/.cache/nixpkgs-review/pr-260712-1/nixpkgs -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
tilt

$ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/anton/.cache/nixpkgs-review/pr-260712-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/260712

1 package built:
tilt

$ /nix/store/0hpn8a73zrxfhxsv5b71ppfixm9dxx4x-nix-2.13.5/bin/nix-shell /home/anton/.cache/nixpkgs-review/pr-260712-1/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-260712-1]$ which tilt
/nix/store/ngkl4wc2zhj6k16bs58q1pg33a6wrrhs-tilt-0.33.6/bin/tilt

[nix-shell:~/.cache/nixpkgs-review/pr-260712-1]$ tilt up

───────────────────────────────────────────────────────────
 🎉  Tiltfile generated at Tiltfile
───────────────────────────────────────────────────────────

Tilt started on http://localhost:10350/
v0.33.6, built

(space) to open the browser
(s) to stream logs (--stream=true)
(t) to open legacy terminal mode (--legacy=true)
(ctrl-c) to exit

[nix-shell:~/.cache/nixpkgs-review/pr-260712-1]$ exit
exit
$ git worktree prune
</pre>
