From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: 2.50.0 -> 2.50.1
Date: Thu, 15 Dec 2022 20:47:01 +0000
Message-ID: <205889.c1353688828@nixpkgs.nixlore.dev>
In-Reply-To: <205889@nixpkgs.nixlore.dev>
References: <205889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205889#issuecomment-1353688828
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just learned that you can't have two forks of the same repository on the same GitHub profile, so instead of removing the fork, we'll focus instead on “fixing” it by aligning its master branch with the official one.

## Step 1. Adding the remote to the official nixpkgs

The first step is to add NixOS/nixpkgs as a Git remote, since this will allow us to obtain the latest version of the  “official” master branch. On your local computer, open a terminal in the forked nixpkgs repository.

Then add NixOS/nixpkgs as a new remote called upstream (the name is not really relevant, it can be anything else):

```
git remote add upstream https://github.com/NixOS/nixpkgs.git
```

Then we need to grab all the modifications which were made on the upstream remote:

```
git fetch upstream
```
