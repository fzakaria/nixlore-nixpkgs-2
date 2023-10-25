From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: granted wrapper script throws return error
Date: Wed, 25 Oct 2023 19:32:37 +0000
Message-ID: <258867.c1779926141@nixpkgs.nixlore.dev>
In-Reply-To: <258867@nixpkgs.nixlore.dev>
References: <258867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258867#issuecomment-1779926141
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivankovnatsky Reproducing my comment from the [above PR](https://github.com/nix-community/home-manager/pull/4604#discussion_r1370866892):

---

This honestly seems like a packaging bug to me. If there is no hope to run the assume script as an actual script then it shouldn't be in `/bin` at all, instead something like `/share/bash/assume.sh` would be more suitable. The file could be patched to unconditionally set (and unset) the `GRANTED_ALIAS_CONFIGURED` variable so the user doesn't have to worry about that.

Perhaps could also place a script in `/bin/assume` that contains something like
``` sh
cat > /dev/stderr <<EOF
It is not possible to run 'assume' directly, you must create a shell alias.

Bash:  alias assume='{nix profile path}/share/bash/assume.sh'
Zsh:    alias assume='{nix profile path}/share/bash/assume.sh'
Fish:    …
EOF

exit 1
```
When the user has created an alias, then I think all shells would run the alias over the above assume script.

---

I don't use granted myself but I think the above makes sense? I realize why the script needs to be "run" through `source` instead of directly. Their script attempts to be clever and detect when run directly or sourced but I think they would benefit from separating the two as I propose above.
