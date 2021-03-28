From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whatsapp-for-linux: init-at 1.1.5
Date: Sun, 28 Mar 2021 21:08:32 +0000
Message-ID: <117908.c808959663@nixpkgs.nixlore.dev>
In-Reply-To: <117908@nixpkgs.nixlore.dev>
References: <117908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117908#issuecomment-808959663
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the commit message, the appropriate thing to do is to rebase the changes into these 2 commits, right? thanks

Yes, I don't know if there's an easy way in git to split commits, but I would roughly do this, in the current situation:
```
git clean # if needed
git co master
git co -B whatsapp-for-linux
curl -L https://github.com/NixOS/nixpkgs/pull/117908.patch | git apply
git add lib/maintainers.nix # I think this path is correct
git cmt -m "maintainers: add <me>"
git add . # add the package
git cmt -m "whatsapp-for-linux: init at <version>"
```
Afterwards, you can edit the expression to actually make it build and run, and everytime you need to change something and you need to commit and push it, do:
```
git commit --amend --no-edit
git push -f # Use the remote name if needed, or use -u to set it once for the remote of your fork
```
