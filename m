From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Tue, 18 Apr 2023 12:01:05 +0000
Message-ID: <226671.c1512963405@nixpkgs.nixlore.dev>
In-Reply-To: <226671@nixpkgs.nixlore.dev>
References: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671#issuecomment-1512963405
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This occurred for me when I tried to run Davinci Resolve via `nix run --impure` or `nix shell --impure`

Yeah. That's the issue. Probably related to #223803?

> but not when I installed it via my host configuration.

This means that your nix channels are not recent enough for the build to fail.

> This + the line
> 
> ```
> /nix/store/5s1yg5l36wzgy1dj0vv1ibarc4g7vrdr-stdenv-linux/setup: line 136: pop_var_context: head of shell_variables not a function context
> ```
> 
> Makes me wonder if this issue is related to how environment variables are managed.

This line has no actual meaning: it simply means that the build fails.
