From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages' clearing of EMACSLOADPATH breaks emacs-async
Date: Thu, 15 Jun 2023 15:10:26 +0000
Message-ID: <237855.c1593257891@nixpkgs.nixlore.dev>
In-Reply-To: <237855@nixpkgs.nixlore.dev>
References: <237855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237855#issuecomment-1593257891
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your reply. What correctness issues exactly do you mean? E.g. when I think of baking PATH using wrapProgram, I would in fact want that PATH envvar to be propagated to any spawned child process.

Looking at emacs-async and the load-path some more, I've found this work-around:
```
nix shell --impure --expr '((import <nixpkgs> {}).emacsWithPackages (e: [ e.dash e.async ])).overrideAttrs (_: { pname = "emacs"; })' --command emacs --batch --eval "
(progn
  (package-initialize)
  (require 'dash)
  (-> \"dash loaded in parent\" message)
  (require 'async)
  (->> (async-start
         \`(lambda ()
             ,(async-inject-variables \"load-path\")
             (require 'dash)
             (-> \"dash loaded in sentinel\" message)))
       async-get
       (message \"parent received: %s\")))"
```
Although it does feel like a hack. Isn't emacs-async's desire reasonable, to "spawn a fresh, functional copy of this Emacs process, with access to all packages"? Or e.g. when launching a child Emacs process for another reason, wouldn't I also want access to the packages, there? Unless it is wrapped by its own wrapper script which bakes other packages, perhaps. And if I don't, I'd expect to have to clear them manually.

What do you think?
