From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: 2.50.0 -> 2.50.1
Date: Thu, 15 Dec 2022 20:49:03 +0000
Message-ID: <205889.c1353690575@nixpkgs.nixlore.dev>
In-Reply-To: <205889@nixpkgs.nixlore.dev>
References: <205889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205889#issuecomment-1353690575
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Step 2. Avoiding data loss

First, make sure there is no important information on your master branch, since we are going to remove it.

GitHub helps us here since it's showing that the master branch is 3 commits ahead (commits that you have in the branch, but they are not present in the official repository) and 44 commits behind (commits that are not present in the fork, meaning that the branch is slightly outdated).

![image](https://user-images.githubusercontent.com/21236836/207963780-a01086a8-14b2-4b20-8a8b-cd80a80b776b.png)

Clicking on “[3 commits ahead](https://github.com/NixOS/nixpkgs/compare/master...MGenerowicz:nixpkgs:master)” reveals:

![image](https://user-images.githubusercontent.com/21236836/207963877-1ab333b5-28d9-44f1-bb54-226d49f0e0a8.png)

From the three modifications, only one is relevant (ledger-live-desktop…), the other ones are merges. These merges are caused by the fact that inside the master branch of the fork, a commit was made which is not present in NixOS/nixpkgs. Thus, Git has to “merge” these two branches together.

Since we have a single commit, we can copy its commit hash (ID), which is displayed to the right of the commit.

![image](https://user-images.githubusercontent.com/21236836/207963940-c94482ae-4d1d-4343-8bde-e1bab5b89f68.png)

In this case, the full commit hash is `107ff4b2b42871d4932b2a27f2283e53a0ad48aa` (in GitHub, press the button to the left of the commit to obtain the full commit hash).
