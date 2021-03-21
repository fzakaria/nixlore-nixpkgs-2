From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-gtk-declarative: unbreak
Date: Sun, 21 Mar 2021 05:19:12 +0000
Message-ID: <117093.c803515150@nixpkgs.nixlore.dev>
In-Reply-To: <117093@nixpkgs.nixlore.dev>
References: <117093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117093#issuecomment-803515150
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LuisChDev, changes to haskell need to be delivered to `haskell-updates`. It seems you've submitted this PR off the master branch, so the bot wasn't allowed to rebase master to `haskell-updates` in your fork. I think the best solution here would be to locally do
```
git checkout haskell-updates
git checkout -b $unique-branch-name
git cherry-pick $hash_of_the_commit_in_this_pr
```

And then open another pull request to merge into `haskell-updates`. I hope that makes sense.
