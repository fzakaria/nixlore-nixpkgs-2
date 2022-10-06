From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: *Flags convert to list from str
Date: Thu, 06 Oct 2022 23:16:09 +0000
Message-ID: <194256.rc989550939@nixpkgs.nixlore.dev>
In-Reply-To: <194256.rc989489838@nixpkgs.nixlore.dev>
References: <194256@nixpkgs.nixlore.dev> <194256.rc989489838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194256#discussion_r989550939
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installed-tests/default.nix b/nixos/tests/installed-tests/default.nix
> @@ -67,7 +67,7 @@ let
>              '' +
>              ''
>                machine.succeed(
> -                  "gnome-desktop-testing-runner ${testRunnerFlags} -d '${tested.installedTests}/share'"
> +                  "gnome-desktop-testing-runner ${toString testRunnerFlags} -d '${tested.installedTests}/share'"

That just ensures that the whole command is passed as a single argument to `sh`. But if we accept list of arguments, I would expect them to properly handle arbitrary values, unlike a argument string, where the user is expected to ensure individual arguments are properly escaped (compare Python’s [`subprocess.run` with and without `shell=True`](https://docs.python.org/3/library/subprocess.html#security-considerations)). Though annoyingly, e.g. `makeFlags` attribute currently does not follow this and values containing spaces will just break.
