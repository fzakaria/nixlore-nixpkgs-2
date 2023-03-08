From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs eshell PATH broken in tramp due to site-start effectively prepending directory
Date: Wed, 08 Mar 2023 18:51:47 +0000
Message-ID: <220187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220187
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Emacs eshell apparently depends on `tramp-own-remote-path` being the first item in `tramp-remote-path` for it to use a remote server or docker containers PATH. I don't see this in the info manual [4.16 How TRAMP finds and uses programs on the remote host](https://www.gnu.org/software/emacs//manual/html_node/tramp/Remote-programs.html) but can confirm that PATH settingi only works in a docker container from eshell if `tramp-own-remote-path` is first.

In nix right now the value of `tramp-remote-path` is:

("/run/current-system/sw/bin" tramp-own-remote-path tramp-default-remote-path "/bin" "/usr/bin" "/sbin"

Because in [site-start.el](https://github.com/NixOS/nixpkgs/blob/ad075bd91580666d97ad5125d78c7c5cd32403c4/pkgs/applications/editors/emacs/site-start.el#L62) it gets appended, but... its only appended after loading `tramp-sh`. 

Many users will have a configuration including:

```elisp
(use-package tramp 
  :config
  (add-to-list 'tramp-remote-path 'tramp-own-remote-path))
```

Since `tramp-sh` loads *after* `tramp` though, that means `tramp-own-remote-path` will never make it to the front of the list.

There is a non-intuitive workaround I'm currently using which probably breaks another thing:

```elisp
(use-package tramp-sh
  :config
  (add-to-list 'tramp-remote-path 'tramp-own-remote-path))
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `(add-to-list 'tramp-remote-path 'tramp-own-remote-path)` to your config (don't evaluate, in open emacs order matters)
2. start emacs
3. open eshell
4. cd /docker:some-container:
5. echo $PATH
6. notice it's not what the container specifies aka what you get with `docker exec -it some-container sh` followed by `echo $PATH` in that container

### Expected behavior

"/run/current-system/sw/bin" is inserted into `tramp-remote-path` /after/ any symbols like `tramp-own-remote-path` and `tramp-default-remote-path`.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

I'm using emacs 30 and emacs-overlay, but given I linked to the nixpkgs emacs source that has the same issue that shouldn't matter here.

### Notify maintainers

@lovek323 @jwiegley @adisbladis @matthewbauer @atemu @the-kenny 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.15, NixOS, 23.05 (Stoat), 23.05.20230304.3c5319a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/qilsyakhi0qmjq9iwxn49g3qbl1rp5m7-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220187
