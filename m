From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: *Flags convert to list from str
Date: Thu, 06 Oct 2022 23:07:32 +0000
Message-ID: <194256.rc989547347@nixpkgs.nixlore.dev>
In-Reply-To: <194256.rc989489838@nixpkgs.nixlore.dev>
References: <194256@nixpkgs.nixlore.dev> <194256.rc989489838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194256#discussion_r989547347
X-GitHub-Login: Artturin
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

it's already escaped in the execute function of the tester https://github.com/NixOS/nixpkgs/blob/5d533d4aafa1668442ceb1c2a475b37536647213/nixos/lib/test-driver/test_driver/machine.py#L539
