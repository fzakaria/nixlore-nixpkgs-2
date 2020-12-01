From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-docker: output informational messages to stderr
Date: Tue, 01 Dec 2020 18:06:05 +0000
Message-ID: <105600.c736724172@nixpkgs.nixlore.dev>
In-Reply-To: <105600@nixpkgs.nixlore.dev>
References: <105600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105600#issuecomment-736724172
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Stderr is for errors, nothing else.

this is a frequent point of confusion. informational messages belong on stderr, allowing filters to act on output while messages still get printed to the terminal. this is a common UNIX idiom

from the dd manpage:

```
status=LEVEL
       The LEVEL of information to print to stderr; 'none'  suppresses  every‐
       thing  but  error messages, 'noxfer' suppresses the final transfer sta‐
       tistics, 'progress' shows periodic transfer statistics
```

see https://unix.stackexchange.com/questions/331611 for more information
