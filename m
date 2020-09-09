From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Wed, 09 Sep 2020 12:15:13 +0000
Message-ID: <95569.c689522992@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#issuecomment-689522992
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     2\. process name typically cannot be changed with interpreted programs. E.g., for Python we use a custom environment variable.
> 
> 
> Now that I am writing this, I don't think it would actually solve 2.

the process name is set via argv[0], right? And that is set in the `execve(2)` call coming from the caller.

>     2\. E.g., for Python we use a custom environment variable.

Do you have a reference to where you set that (and why)?
