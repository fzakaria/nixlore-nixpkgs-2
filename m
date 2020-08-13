From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Thu, 13 Aug 2020 05:46:45 +0000
Message-ID: <94658.c673274719@nixpkgs.nixlore.dev>
In-Reply-To: <94658@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#issuecomment-673274719
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a macOS builder running at the moment. Graham won't be able to apply fixes to ofborg due to personal reasons that would make them work better together with github actions. Hence my proposal is to start those actions manually:

```
on: 
  issue_comment:
    types: [created]
name: Build packages mentioned in commits
jobs:
  build:
    name: build
    if: github.event.issue.pull_request != '' && contains(github.event.comment.body, '/build')
    runs-on: ubuntu-latest # and macOS?
    steps:
    - name: Checkout the latest code
      uses: actions/checkout@v2
    # ...
```

That should be a good compromise for people that want to test packages on different platforms, no?
Also it would gives us the opportunity to test new actions before enabling them by default.
