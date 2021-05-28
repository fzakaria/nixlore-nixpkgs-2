From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix neovim.override
Date: Fri, 28 May 2021 20:56:49 +0000
Message-ID: <124785.c850665949@nixpkgs.nixlore.dev>
In-Reply-To: <124785@nixpkgs.nixlore.dev>
References: <124785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124785#issuecomment-850665949
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah alright, well vader might be a bit overkill since there doesn't need to be all that much logic in vim itself. Checking whether a plugin is loaded or a variable is set can probably done straight from the cli.

As an example here's something I found to capture the output of a variable.
```sh
$ nvim -e +"let g:hello = 'Hello World'" +"redir>>/dev/stdout | echo g:hello | redir END" -scq!

Hello World
```
