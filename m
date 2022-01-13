From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lispPackages: Just use CL_SOURCE_REGISTRY, not both CL_SOURCE_REGISTRY and asdf:initialize-source-registry
Date: Thu, 13 Jan 2022 22:16:53 +0000
Message-ID: <154939.c1012560655@nixpkgs.nixlore.dev>
In-Reply-To: <154939@nixpkgs.nixlore.dev>
References: <154939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154939#issuecomment-1012560655
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, a script (run under `nix develop`) that formerly mucked about with `asdf:*central-registry*`, but is getting updated for ASDF best practices.

One could also easily imagine a userinit file that used a call like
```
(asdf:initialize-source-registry
  '(:source-registry
     (:tree (:home "src"))
     :inherit-configuration))
```
which would also wipe out any Nix-provided Lisp packages in shells.
