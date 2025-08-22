From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Fri, 22 Aug 2025 06:28:43 +0000
Message-ID: <195117.c3213198044@nixpkgs.nixlore.dev>
In-Reply-To: <195117@nixpkgs.nixlore.dev>
References: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-3213198044
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error when trying to use a git+ssh input from within a Github Actions workflow.

I was able to resolve the issue by doing the following:

- Installing openssh before trying to work with the flake
- Setup an SSH agent (I cheated by using the `webfactory/ssh-agent` action)
- Add github to known_hosts, which for me is in `/private/var/lib/github-runners/.ssh/known_hosts`, and not `~/.ssh/known_hosts`)
