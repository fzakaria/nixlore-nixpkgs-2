From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup not cached and unable to build
Date: Wed, 04 Oct 2023 15:27:45 +0000
Message-ID: <259000.c1747125678@nixpkgs.nixlore.dev>
In-Reply-To: <259000@nixpkgs.nixlore.dev>
References: <259000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259000#issuecomment-1747125678
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue.  Checking https://hydra.nixos.org/build/237177954 I think the problem might be related to this commit:
```
commit 378fbaff985bb69424db700f0ec67aad8f83ad6f
Merge: 4b786de43927 54068e71ebb3
Author: Nick Cao <nickcao@nichi.co>
Date:   Mon Oct 2 09:50:22 2023 -0400

    Merge pull request #256497 from NickCao/python-msgpack
    
    python310Packages.msgpack: 1.0.5 -> 1.0.7
```
Apparently borg requires a very specific version of `msgpack`, and therefore supplies its own copy.  But it looks like nix package is picking up the system `msgpack` if the commit above is breaking the application.
