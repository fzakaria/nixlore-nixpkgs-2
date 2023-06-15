From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages' clearing of EMACSLOADPATH breaks emacs-async
Date: Thu, 15 Jun 2023 05:56:49 +0000
Message-ID: <237855.c1592414126@nixpkgs.nixlore.dev>
In-Reply-To: <237855@nixpkgs.nixlore.dev>
References: <237855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237855#issuecomment-1592414126
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some quick checking of the emacs-async sources and they use this to find what path to invoke: 
```elisp 
(expand-file-name invocation-name invocation-directory)
```

I don't know what the right solution is to make this work as setting `invocation-directory` to the wrapper is bound to fail in various interesting ways and reverting the `EMACSLOADPATH` is not an option either because of correctness issues.
