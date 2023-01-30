From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylish: fix missing dependencies
Date: Mon, 30 Jan 2023 21:44:35 +0000
Message-ID: <209728.c1409392968@nixpkgs.nixlore.dev>
In-Reply-To: <209728@nixpkgs.nixlore.dev>
References: <209728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209728#issuecomment-1409392968
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. 

In short, resholve tries to find external dependencies in shell scripts and help us rewrite them to paths in the Nix store. This helps us be more confident that all of a script's dependencies are known/present and (ideally) keep the script from breaking if the user runs it with a weird PATH.

Since Nix, styli.sh, and resholve are all complex in their own ways, I think it makes sense to set this aside until you've got your sea legs. The main takeaway is that running styli.sh through resholve identified several dependencies that aren't already set in your wrapper. You can see those (3 are commented out since I'm trying this on macOS) at:

https://github.com/abathur/nixpkgs/commit/356d4735ea8731b2efc08c54705e62e51c6137f2#diff-40237ba1afd13dd5b24f25599406fccb4f23f9463d518148d943af4463779818R48-R64

I don't know enough about styli.sh to know if it's right to add them all, but some of them may be worth adding.
