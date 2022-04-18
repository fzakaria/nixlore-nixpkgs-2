From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didyoumean: init at 1.1.0
Date: Mon, 18 Apr 2022 03:26:33 +0000
Message-ID: <169146.c1101057045@nixpkgs.nixlore.dev>
In-Reply-To: <169146@nixpkgs.nixlore.dev>
References: <169146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169146#issuecomment-1101057045
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hisbaan 

Oops, commented on the Reddit post first. 

This is what I would settle on for the installation command:
```bash
nix-env -iA nixpkgs.didyoumean
```

The expression in this PR will need to be updated for future releases, but we pin to explicit revisions in nixpkgs, anyway, so using the master/git version would fundamentally work the same way. 

We do, however, have some services that automatically create PRs for packages based on information from repology. 

Once these PRs are made, somebody installs the package (which has already been built and cached), verifies things still work okay, then approve/merge. 

[Here](https://github.com/NixOS/nixpkgs/pull/162071) is an example of an automated PR using the service I mentioned.
