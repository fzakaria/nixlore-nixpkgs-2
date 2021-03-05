From: "Rovanion" <Rovanion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus: Added package prometheus-slurm-exporter
Date: Fri, 05 Mar 2021 10:06:30 +0000
Message-ID: <112010.c791316452@nixpkgs.nixlore.dev>
In-Reply-To: <112010@nixpkgs.nixlore.dev>
References: <112010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112010#issuecomment-791316452
X-GitHub-Login: Rovanion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again all!
I have tried my best to set up both unit tests and system tests for prometheus-slurm-exporter. In doing the former I discovered that prometheus-slurm-exporter had no actual unit tests, they only ever printed the output of a parser function without checking that the output was what was expected. So after splitting up the unit tests and system tests of prometheus-slurm-exporter I wrote unit tests for all the parser functions interfacing with the Slurm commands. I also wrote system tests which invokes the actual system commands. These are now available in `make unittest` and `make systemtest` of the project.

Being done with that I've now tried my hands at setting up NixOS system tests again. But I'm now stuck where nix-specific knowledge is needed, and I would like to ask for help: The problem is that the Slurm commands, like `sinfo` and `sacct`, need `/etc/slurm.conf` for them to work. But this config file is not present after the Slurm service has been installed on the machine.

Looking at the source code that defines the Slurm service `nixos/modules/services/computing/slurm/slurm.nix` it seems like the Slurm commands are put in a wrapper that prepends `SLURM_CONF="${etcSlurm}/slurm.conf"` to each of the command invocations. Now this obviously works for when `sinfo` is run from a shell that has the `PATH` set up like Nix wants it to, but the Go service prometheus-slurm-exporter seems to be missing this.

So does anyone know how to set up the `PATH` for Go processes, or how to get the `${etcSlurm}` path so that I can patch the prometheus-slurm-exporter source to prepend it to all subprocess invocations, or some other way to address this issue? Because right now the `prometheus-slurm-exporter` fails to gather data because the subprocesses fail to find the Slurm configuration.

And another question: Is it possible to find the source code of the `prometheus-slurm-exporter` during the NixOS testing infrastructure run and run `make systemtest`?
