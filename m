From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 20 Aug 2021 05:42:36 +0000
Message-ID: <126713.c902446538@nixpkgs.nixlore.dev>
In-Reply-To: <126713@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#issuecomment-902446538
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ rg create_machine
nixos/tests/hibernate.nix
71:          return create_machine(

nixos/tests/installer.nix
99:      def create_machine_named(name):
100:          return create_machine({**default_flags, "name": name})
138:      machine = create_machine_named("boot-after-install")
196:      machine = create_machine_named("rebuild-switch")
216:      machine = create_machine_named("boot-after-rebuild-switch")
226:      machine = create_machine_named("clone-default-config")
246:      machine = create_machine_named("clone-alternate-config")

nixos/tests/common/ec2.nix
60:        machine = create_machine({"startCommand": start_command})

nixos/tests/boot.nix
36:            machine = create_machine(${machineConfig})
77:            machine = create_machine(${machineConfig})
```

```
@GrahamcOfBorg test common.ec2
@GrahamcOfBorg test hibernate
```
