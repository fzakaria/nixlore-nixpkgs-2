From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package auctex fails to be fetched
Date: Mon, 15 Feb 2021 15:33:21 +0000
Message-ID: <110796.c779297144@nixpkgs.nixlore.dev>
In-Reply-To: <110796@nixpkgs.nixlore.dev>
References: <110796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110796#issuecomment-779297144
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I filed https://debbugs.gnu.org/cgi/bugreport.cgi?bug=46441

According to the bug discussion we could use the `externals/<package>` branches in <http://git.savannah.gnu.org/cgit/emacs/elpa.git>` to build the elpa packages.

We somehow need to get the git revisions. There are at least two possibilities for doing this which copy (A) or use directly (B) the code used by ELPA to build the packages. Both start with a checked out elpa `main` branch.

**Edit:** This is not particularly nice, compared to just downloading an index of packages.

Here are the procedures: (click to expand)
First, we clone and prepare the repo of 254 MB:
```sh
sh $ git clone https://git.savannah.gnu.org/git/emacs/elpa.git
sh $ cd elpa
sh $ make # checks out branch elpa-admin to worktree admin/ and links Makefile
```
We store some helper functions in `rev.el`:
```elisp
(defun main-file (pkgname) (elpaa--main-file (elpaa--get-package-spec pkgname)))

(defun release-rev (pkgname)
  (elpaa--get-release-revision
    (expand-file-name pkgname "packages")
    (elpaa--get-package-spec pkgname)))

(defun with-first-arg (f) (apply f (cons (pop command-line-args-left) nil)))

(defun cli-princ-main-file () (princ (with-first-arg 'main-file)))

(defun cli-princ-release-rev () (princ (with-first-arg 'release-rev)))
```
## A
```sh
sh $ pkg=auctex
sh $ main_file="$(emacs --batch -Q -l admin/elpa-admin.el -l rev.el -f cli-princ-main-file)"
sh $ git log -n1 --oneline --no-patch --pretty=format:%H \
        -L "/^;;* *\(Package-\)\?Version:/,+1:$main_file" origin/externals/"$pkg"
```
## B

This uses the `git log` command line from *A* internally, only for a checked out directory `packages/<package>`.
```sh
sh $ pkg=auctex
sh $ make packages/"$pkg"
sh $ emacs --batch -Q -l admin/elpa-admin.el -l rev.el -f cli-princ-release-rev "$pkg"
```
