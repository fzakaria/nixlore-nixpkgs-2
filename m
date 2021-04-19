From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Add_a_warning_comment_on_commits_that_violate_h?= =?utf-8?q?ttps://github.com/NixO=E2=80=A6?=
Date: Mon, 19 Apr 2021 20:12:49 +0000
Message-ID: <119859.rc616146238@nixpkgs.nixlore.dev>
In-Reply-To: <119859.patch.436161a2b83c@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev> <119859.patch.436161a2b83c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859#discussion_r616146238
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/direct-push.yml b/.github/workflows/direct-push.yml
> @@ -0,0 +1,28 @@
> [...]
> +  push:
> +    branches:
> +     - master
> +     - release-**
> +jobs:
> +  build:
> +    runs-on: ubuntu-latest
> +    env:

```suggestion
    runs-on: ubuntu-latest
    if: github.repository_owner == 'NixOS'
    env:
```
This limits the action from running in forks. This is set in the other actions, e.g.
https://github.com/NixOS/nixpkgs/blob/213fcedc176d05baced96f53d5c36c28311c0151/.github/workflows/labels.yml#L10
