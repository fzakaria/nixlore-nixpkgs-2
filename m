From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildMaven duplicate dependencies don't build any longer
Date: Fri, 11 Nov 2022 04:14:46 +0000
Message-ID: <200312.c1311208474@nixpkgs.nixlore.dev>
In-Reply-To: <200312@nixpkgs.nixlore.dev>
References: <200312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200312#issuecomment-1311208474
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the relevant code
```
  repo = linkFarm "maven-repository" (lib.forEach dependencies (dependency: {
    name = dependency.layout;
    path = dependency.drv;
  }));
  ```

That must mean the dependencies are present more than once?

I'll try to investigate this weekend unless you had made progress.
