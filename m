From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Tue, 20 Apr 2021 18:41:42 +0000
Message-ID: <119966.c823514320@nixpkgs.nixlore.dev>
In-Reply-To: <119966@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#issuecomment-823514320
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My question is why you think this should be devshell and not a regular shell.nix. I understand the advertised difference is a cleaner environment, but for me that would not warrant introducing a (circular!) dependency on an unstable tool. To get going it should be enough to include the necessary tools in the shell and print a message in shellHook.

It's really just a knowledge pool, I want to tap into. I wouldn't be able to implement anything alike (with all the optimizations and polished edge cases) myself. It would mean I'm in the git log and I'll be pinged to the rescue. I can correspond for devshell, though, (to a certain extend) since I'm actively using it wherever I can and also am a contributor, there.

I just _believe_ that plain `mkShell` behaves pretty awkward for what we want to achieve here.

> We should consider making it optional though, such as by only providing a menu command, or keeping it really really short, with a reference to more detailed instructions. Just imagine regular developers seeing it every time they cd nixpkgs.

It happens so that invoking via `nix-shell` doesn't expose the menu. We can also lobby upstream for a documented solution. If this gets merged, such solution should emerge within a matter of weeks.

---

I also want to note, how [easy](https://github.com/divnix/devos/blob/03e28433ce90f84ef0f848f92516ffd5171dde21/lib/pkgs-lib/shell/default.nix#L29-L31) it is [via this](https://github.com/divnix/devos/blob/core/lib/pkgs-lib/shell/pre-commit.sh) to implement [git hooks](https://github.com/numtide/devshell/blob/master/extra/git/hooks.nix) or a language specific templating module by analogy to how [existing devshell modules are made](https://github.com/numtide/devshell/tree/master/extra/language).
