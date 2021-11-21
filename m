From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: add polling_condition
Date: Sun, 21 Nov 2021 17:27:00 +0000
Message-ID: <146905.rc753830726@nixpkgs.nixlore.dev>
In-Reply-To: <146905@nixpkgs.nixlore.dev>
References: <146905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146905#discussion_r753830726
X-GitHub-Login: tfc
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

hm... i am a bit unhappy with the machine knowing about the driver, and driver-knowledge becoming part of the machine interface.

can we maybe discuss if throwing exceptions from the driver at the machines in case something goes bad (like vscodium quitting)?
