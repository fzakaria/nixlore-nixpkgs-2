From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mixRelease: integrate mix2nix
Date: Thu, 20 May 2021 23:46:50 +0000
Message-ID: <123606.c845554017@nixpkgs.nixlore.dev>
In-Reply-To: <123606@nixpkgs.nixlore.dev>
References: <123606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123606#issuecomment-845554017
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson @ydlr thanks a lot for your comments on this!

- Regarding the mix.lock format. The conversation in the elixir dev mailing list had one answer saying that the mix.lock format had been stable for a while and that there are no planned changes.
- Regarding FOD being the only way to manage a lot of dependencies, understood.
- Regarding removing FOD.
If we use the buildInputs parameter instead to pass dependencies, the problem lies in the fact that we need to make a check that if there are nix dependencies, then there can't be FOD. As things stand, this check is done in
`assert mixNixDeps != { } -> mixFodDeps == null;`
if we use buildInputs however, that would become
`assert buildInputs != [] -> mixFodDeps == null;`
That means that somebody using FOD, will not be able to use buildInputs anymore. Which is a little weird IMO.
(let me know if you want to go into more details as to why the check is needed)
(one example of where buildInputs might be needed even with fod would be phoenix with elixir 12. Apparently you need libstdc++ to be available. So any phoenix app wanted to use FOD will need the buildInputs.)

Here is what I propose going forward.
- We don't remove mixFodDeps.
- We keep the mixNixDeps api even if it is a little clumsy for now.

If you have a solution that would enable using `buildInputs`, I'm open of course.
