From: "davidsierradz" <davidsierradz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-completions: avoid collision with trashy
Date: Tue, 04 Jul 2023 20:09:46 +0000
Message-ID: <212522.c1620685337@nixpkgs.nixlore.dev>
In-Reply-To: <212522@nixpkgs.nixlore.dev>
References: <212522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212522#issuecomment-1620685337
X-GitHub-Login: davidsierradz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`zsh-completions` removed `_trash` completions, but there is not release yet. So we can accept this to resolve the issue right now, or wait until there is a new zsh-completions release: [Remove _trash* because trashcli support completion by Freed-Wu · Pull Request #895 · zsh-users/zsh-completions](https://github.com/zsh-users/zsh-completions/pull/895)

BTW, to fix collisions for all commands:

```diff
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
modified: pkgs/shells/zsh/zsh-completions/default.nix
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
@ pkgs/shells/zsh/zsh-completions/default.nix:20 @ stdenv.mkDerivation rec {

     # tmuxp install it so avoid collision
     rm $out/share/zsh/site-functions/_tmuxp
+
+    # trash-cli install it so avoid collision
+    # TODO: remove this after zsh-completions is updated (> 0.34.0)
+    rm $out/share/zsh/site-functions/_trash{,-empty,-list,-restore,-put}
   '';

   meta = {
```
