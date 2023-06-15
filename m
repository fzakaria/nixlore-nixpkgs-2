From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: make update.sh more robust
Date: Thu, 15 Jun 2023 12:16:35 +0000
Message-ID: <237909.c1592933251@nixpkgs.nixlore.dev>
In-Reply-To: <237909@nixpkgs.nixlore.dev>
References: <237909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237909#issuecomment-1592933251
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is just changing the need in which dir people run the script from.

May I suggest to run this:
```
nix-build -A lemmy-server -A lemmy-ui --dry-run
```
at the beginning of the script and if by any reason it fails have a nice error message for the user, something in the lines of:
```
Error: Please check from which directory you ran the script from, it needs to be run from ./nixpkgs/blabla/ directory. 
```

Edit: it really does not matter the requirements on where the script is being run, what matter is meaningful error.
