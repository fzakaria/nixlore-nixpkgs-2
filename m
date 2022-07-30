From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Sat, 30 Jul 2022 18:55:20 +0000
Message-ID: <113317.c1200276772@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#issuecomment-1200276772
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce your problem. On my checkout I run
> 
> ```
> nix build -f default.nix pkgs.postrunner
> result/bin/postrunner --version
> 1.0.5
> ```

That works for me as well

> ```
> result/bin/postrunner version
> ERROR: Unknown command 'version'. See 'postrunner -h' for more information.
> ```

This gives the `Permission denied` problem for me. I'm curious if `nix-build -A postrunner.tests` works for you - since that runs `postrunner version` it shouldn't succeed in this form, should it?

Anyway, since the documented behavior seems to work (and it's just the error reporting when using an invalid command that seems rather loud on my side) I guess this PR LGTM after fixing the test condition.
