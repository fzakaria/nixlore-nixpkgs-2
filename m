From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Wed, 24 May 2023 08:13:19 +0000
Message-ID: <195117.c1560653211@nixpkgs.nixlore.dev>
In-Reply-To: <195117@nixpkgs.nixlore.dev>
References: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-1560653211
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to fetch private repository using ssh:

```
fetchGit {
    url = "ssh://git@github.com/user/example.git";
    rev = "?";
    ref = "?";  #Branch name
  };
  
```
  Preconditions: 
  1) Your ssh keys to access the repository are available in `~/.ssh`
  2) `ssh://git@github.com/user/example.git` must be there in your known hosts `~/.ssh/known_hosts`
