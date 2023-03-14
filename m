From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs eshell PATH broken in tramp due to site-start effectively prepending directory
Date: Tue, 14 Mar 2023 23:57:38 +0000
Message-ID: <220187.c1469022069@nixpkgs.nixlore.dev>
In-Reply-To: <220187@nixpkgs.nixlore.dev>
References: <220187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220187#issuecomment-1469022069
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried and failed to make a reproduction of this, so maybe this is just misunderstanding on my part. Using the docker haskell container I assumed that `/root/.cabal/bin` would be added and printed out with:

```emacs-lisp
(require 'tramp)
(message "")

(message "using the docker haskell image")
(message (concat "path should be: " "/root/.cabal/bin:/root/.local/bin:/opt/ghc/9.4.2/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"))

(message "show that using tramp-own-remote-path isn't sufficient")
(let ((docker-container-id (string-trim (shell-command-to-string "docker run -it --rm --detach haskell"))))
  (let ((default-directory (concat "/docker:" docker-container-id ":"))
	(tramp-remote-path '(tramp-own-remote-path)))
        (message docker-container-id)
	(message (concat "path is: " (truncate-string-to-width (eshell-command-result "echo $PATH") 100)))))

```

https://github.com/ParetoOptimalDev/nixpkgs-issue-220187-repro/blob/main/config.el
