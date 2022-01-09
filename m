From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit-formatter: init at 0.2.1
Date: Sun, 09 Jan 2022 17:59:43 +0000
Message-ID: <154110.c1008345754@nixpkgs.nixlore.dev>
In-Reply-To: <154110@nixpkgs.nixlore.dev>
References: <154110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154110#issuecomment-1008345754
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/Eliot00/commit-formatter/blob/2752a3b845b3d43a4442f6fe64b619af3f46eafd/src/main.rs#L42 Maybe we need to wrap the program to make sure we have git in PATH?
> 
> ```nix
> wrapProgram $out/bin/git-cf --prefix PATH : "${lib.makeBinPath [ git ]}"
> ```

It's perfectly normal for programs to rely on having certain things in `PATH`. I don't think we should be wrapping anything here.

Imagine if I have `myCustomGit` in path as `git` and for whatever reason this program isn't working as I expect. Finding out someone had wrapped it to use another `git` than the one in my `PATH` for no good reason would be very frustrating.
