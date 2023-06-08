From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit pygrep hooks fail: Error while finding module specification for 'pre_commit.languages.pygrep'
Date: Thu, 08 Jun 2023 01:02:13 +0000
Message-ID: <173707.c1581732890@nixpkgs.nixlore.dev>
In-Reply-To: <173707@nixpkgs.nixlore.dev>
References: <173707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173707#issuecomment-1581732890
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the above fix is insufficient.  While `pre-commit run --all` works correctly, the hook installed into `.git/hooks/pre-commit` doesn't have the Python environment with the pygrep package.

```
1 winston@stargate ~/.emacs.d $ pre-commit run --all
Trim Trailing Whitespace.................................................Passed
Fix End of Files.........................................................Passed
Check Yaml...............................................................Passed
Check for added large files..............................................Passed
Ensure no custome-set-* forms are committed..............................Failed
- hook id: emacs-no-custom-set-forms
- exit code: 1

init.el:15:(custom-set-variables
init.el:16: ;; custom-set-variables was added by Custom.
init.el:24:(custom-set-faces
init.el:25: ;; custom-set-faces was added by Custom.

1 winston@stargate ~/.emacs.d $ rm .git/hooks/pre-commit
winston@stargate ~/.emacs.d $ pre-commit install
pre-commit installed at .git/hooks/pre-commit
winston@stargate ~/.emacs.d $ git commit
[WARNING] Unstaged files detected.
[INFO] Stashing unstaged files to /home/winston/.cache/pre-commit/patch1686186067-99444.
Trim Trailing Whitespace.................................................Passed
Fix End of Files.........................................................Passed
Check Yaml...............................................................Passed
Check for added large files..............................................Passed
Ensure no custome-set-* forms are committed..............................Failed
- hook id: emacs-no-custom-set-forms
- exit code: 1

/nix/store/rpri9nb8xpwwqakyrqbg8zdslkjs2hd3-python3-3.10.11/bin/python3.10: Error while finding module specification for 'pre_commit.languages.pygrep' (ModuleNotFoundError: No module named 'pre_commit')

[INFO] Restored changes from /home/winston/.cache/pre-commit/patch1686186067-99444.
1 winston@stargate ~/.emacs.d $ .git/hooks/pre-commit
[WARNING] Unstaged files detected.
[INFO] Stashing unstaged files to /home/winston/.cache/pre-commit/patch1686186082-99715.
Trim Trailing Whitespace.................................................Passed
Fix End of Files.........................................................Passed
Check Yaml...............................................................Passed
Check for added large files..............................................Passed
Ensure no custome-set-* forms are committed..............................Failed
- hook id: emacs-no-custom-set-forms
- exit code: 1

/nix/store/rpri9nb8xpwwqakyrqbg8zdslkjs2hd3-python3-3.10.11/bin/python3.10: Error while finding module specification for 'pre_commit.languages.pygrep' (ModuleNotFoundError: No module named 'pre_commit')

[INFO] Restored changes from /home/winston/.cache/pre-commit/patch1686186082-99715.
```

tested on: `22.11.20230420.7c78694 (Raccoon)`
