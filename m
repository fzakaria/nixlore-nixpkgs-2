From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-cli writes absoloute executable store path to gitconfig
Date: Sun, 17 Apr 2022 22:25:56 +0000
Message-ID: <169115.c1100959472@nixpkgs.nixlore.dev>
In-Reply-To: <169115@nixpkgs.nixlore.dev>
References: <169115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169115#issuecomment-1100959472
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please report this upstream, better for it to be fixed there. 

As the workaround is very simple (just edit out the store paths in `~/.gitconfig`) I really don't want to have to carry a patch or otherwise hack around it.

```
[credential "https://github.com"]
	helper = 
	helper = !gh auth git-credential
[credential "https://gist.github.com"]
	helper = 
	helper = !gh auth git-credential

```
