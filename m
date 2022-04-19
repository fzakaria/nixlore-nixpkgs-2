From: "benotn" <benotn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: preload autoloads
Date: Tue, 19 Apr 2022 09:32:34 +0000
Message-ID: <168954.c1102386920@nixpkgs.nixlore.dev>
In-Reply-To: <168954@nixpkgs.nixlore.dev>
References: <168954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168954#issuecomment-1102386920
X-GitHub-Login: benotn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this seems to have triggered an error when compiling the emacsPgtkGcc derivation of the emacs-overlay:

https://github.com/nix-community/emacs-overlay/runs/6057408352?check_suite_focus=true#step:6:35621

```
Error: native-compiler-error-empty-byte ("/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el" "/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el")
  debug-early-backtrace()
  debug-early(error (native-compiler-error-empty-byte "/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el" "/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el"))
  signal(native-compiler-error-empty-byte ("/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el" "/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el"))
  comp--native-compile("/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el")
  batch-native-compile()
  command-line-1(("--eval" "(add-to-list 'native-comp-eln-load-path \"/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/native-lisp/\")" "-f" "batch-native-compile" "/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/site-start.el" "/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/subdirs.el" "/nix/store/3s6csxzg9nxd478da4r2fc7s486kjyn9-emacs-packages-deps/share/emacs/site-lisp/nix-generated-autoload.el"))
```
