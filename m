From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picom-allusive: init for 0.3.1
Date: Sun, 01 Oct 2023 07:53:42 +0000
Message-ID: <257979.r1651855385@nixpkgs.nixlore.dev>
In-Reply-To: <257979@nixpkgs.nixlore.dev>
References: <257979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257979#pullrequestreview-1651855385
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks again. I am not sure what those two issues mean or how to fix them. If you could help that would be greatly appreciated 😁

So basically:

![2023-10-01_08-40](https://github.com/NixOS/nixpkgs/assets/89321978/79e89a35-9398-4d25-92a3-86b4d202b986)

We want commits in the green boxes here, they're good, but we don't want the red ones. 

One approach that works for me locally is rolling back the commits with `git reset --soft HEAD~4`. Then, I unstaged the files with `git restore --staged .`, and first added `git add maintainers/maintainer-list.nix `, then commited that as `git commit -m "maintainers: add allusive"`, then I added the rest of it `git add .`, then commited that as `git commit -m "picom-allusive: init for 0.3.1"`. Finally, I would `git push --force`, but beware that is a potentially destructive operation.
