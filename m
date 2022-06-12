From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Sun, 12 Jun 2022 19:48:56 +0000
Message-ID: <177331.c1153275529@nixpkgs.nixlore.dev>
In-Reply-To: <177331@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#issuecomment-1153275529
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried running this using `nix run` and it may be ideal to add `mainProgram = "sil"` as well (please see https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-run.html#description for more unformation on this).

Thanks, fixed that! I didn't try it with `nix run` and it's something I'll do in the future for sure.

> Additionally, when running it after building it, it simply produces the following message:
> 
> ```
> ./result/bin/sil: Cannot create the '~/.sil/apex/scores.raw' file!
> 
> The 'lib' directory is probably missing or broken.
> Perhaps the archive was not extracted correctly.
> See the manual for more information.
> ```
> 
> Am I missing something here?

No you're not. I have introduced that by replacing `--run ...` with a `--set ...` in the `wrapProgram` call, and it has worked on my machine because I already had the directory from tests before that, sorry. The `~/.sil` was in single quotes in the wrapper script, so no shell expansion took place. Should be fixed now as well. Thanks for trying it out!

Edit: @necrophcodr In my mails I saw another comment of yours regarding `install`. I guess that's been deleted, or am I looking int the wrong place?
