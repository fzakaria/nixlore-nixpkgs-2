From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sun, 21 Nov 2021 18:43:07 +0000
Message-ID: <146905.rc753838668@nixpkgs.nixlore.dev>
In-Reply-To: <146905.rc753830726@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev> <146905.rc753830726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r753838668
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -1133,12 +1142,14 @@ def cmd(scripts: List[str]) -> Iterator[NixStartScript]:
> [...]
> +        self.failure_modes = []
>          self.machines = [
>              Machine(
>                  start_command=cmd,
>                  keep_vm_state=keep_vm_state,
>                  name=cmd.machine_name,
>                  tmp_dir=tmp_dir,
> +                driver=self,

This was the first approach I tried to take. However, it's more complicated to throw exceptions between threads than I thought... I couldn't get it to work, not sure if it's actually possible to do this in a nice way.
