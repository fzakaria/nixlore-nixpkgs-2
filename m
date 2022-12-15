From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: 2.50.0 -> 2.50.1
Date: Thu, 15 Dec 2022 20:57:58 +0000
Message-ID: <205889.c1353699074@nixpkgs.nixlore.dev>
In-Reply-To: <205889@nixpkgs.nixlore.dev>
References: <205889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205889#issuecomment-1353699074
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Step 3. Recreating the master branch

The first step is to go to a different branch than the one we are deleting. In this case we can move to the “official” branch:

```
git checkout upstream/master
```

Then we need to delete our main branch:

```
git branch -D master
```

The next step is to recreate the branch based on the latest version of the official one:

```
git checkout -b master upstream/master
```

The changes that we did were made only locally, now we need to push our changes to GitHub as well. If we try to do a normal push GitHub would not allow us because we are trying to replace the branch with something else, so we will do a force push:

```
git push -u origin master --force
```

Now when you go back to GitHub, the master branch should appear clean:

![image](https://user-images.githubusercontent.com/21236836/207965632-90fa8ab9-a703-46dd-a393-6b5dfb1b7c87.png)
