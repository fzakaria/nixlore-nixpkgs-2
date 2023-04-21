From: "misumisumi" <misumisumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty leaks packages into system environment
Date: Fri, 21 Apr 2023 04:39:21 +0000
Message-ID: <171972.c1517246577@nixpkgs.nixlore.dev>
In-Reply-To: <171972@nixpkgs.nixlore.dev>
References: <171972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171972#issuecomment-1517246577
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am from #186243.
After a day of trial and error, I got a method that works for me and I share it with you.
It is simple though, just append 
```
PATH=$(echo "$PATH" | sed 's/\/nix\/store\/[a-zA-Z._0-9-]\+\/bin:\?//g' | sed 's/:$//')
export PATH="$PATH"
```
to your .zshrc or .bashrc.
This is in response to the fact that the only PATH included in the wrapper is /nix/store,
It is only valid within a shell session, so side effects may be minimal.
