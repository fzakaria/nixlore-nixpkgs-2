From: "silviogutierrez" <silviogutierrez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 04 Jun 2020 19:31:30 +0000
Message-ID: <89493.c639070601@nixpkgs.nixlore.dev>
In-Reply-To: <89493@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#issuecomment-639070601
X-GitHub-Login: silviogutierrez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, for your popularity metric, I believe it measures projects that refer to it or depend on it somehow. It's low *precisely* because people are downloading and checking this into their repo. Bash does not have a standout package manager[1]. So I guess since I think nix is so useful, it should embrace the ability to package bash. The fact that the coreutils etc are already standardized inside nix is a very nice benefit.

Regarding maintainability: I guess that's subjective. It's got recent commits and a few issues triaged. But yea, it's not super active. I suppose where you see "unmaintained" I see "finished".

Regarding nix/docker: in other distros and docker image, the root images are highly specialized. Yes you can install and run node inside the python3.8 image, or vice versa. The NixOS image is *amazing* for having the same environment in production that you have in development. This is something fewer people realize and I plan to write about. Also totally a tangent, but I'm on a nix bender right now.[2]. So it's very easy to have your Node and Python servers inside the same docker image (negating the need for full-on orchestration).

Regarding using git submodules: I think that's a personal thing. I'm not a huge fan. And I'm on the quixotic quest to achieve single `shell.nix` nirvana.

So to summarize, all kind of related:
- Long term: I think there's a great opportunity for nix to embrace bash scripts or "binaries". It can replace the million ad-hoc ways people depend on bash utilities and scripts. As we both agree, perhaps not necessarily in `nixpkgs` but through a simple `sourceShellFromGit` DSL or the like.
- I don't see this as unmaintained, but I'm not sure if there's an objective criteria (time to response for security bugs perhaps?)
- I didn't realize this actually required justification (which is fine, of course). I thought of it as a no-brainer. Evidently it's not, so by all means, I don't want to take up too much of your time if this is less of an addition to nix than a concession by nix.





[1] I don't really see https://github.com/bpkg/bpkg as having taken off.

[2] Images do tend to be much larger though.
