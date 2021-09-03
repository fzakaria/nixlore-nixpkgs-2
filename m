From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitaly: Fix gitaly-git2go binary name
Date: Fri, 03 Sep 2021 11:22:42 +0000
Message-ID: <136569.c912464600@nixpkgs.nixlore.dev>
In-Reply-To: <136569@nixpkgs.nixlore.dev>
References: <136569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136569#issuecomment-912464600
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported this change, together with the 14.2.3 update, to release-21.05. The backported version doesn't detect the version number:

```
[yuka@yuyu:~/proj/nixpkgs]$ git log --oneline | head -n3
a209ee12e1e gitlab: add back grpc patch
3fef3bfffa4 gitlab: 14.2.1 -> 14.2.3
60deb0d7220 gitaly: Fix gitaly-git2go binary name

[yuka@yuyu:~/proj/nixpkgs]$ nix-build -A gitaly
/nix/store/h6r5kj1axs3sj23g8pp0f4a46mg17xlh-gitaly-14.2.3

[yuka@yuyu:~/proj/nixpkgs]$ ./result/bin/gitaly --version
Gitaly, version 

[yuka@yuyu:~/proj/nixpkgs]$ 
```

But we can worry about that later in the backport PR.
