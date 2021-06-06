From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/test-driver: cleanup "dead" code
Date: Sun, 06 Jun 2021 17:45:16 +0000
Message-ID: <125971.c855435409@nixpkgs.nixlore.dev>
In-Reply-To: <125971@nixpkgs.nixlore.dev>
References: <125971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125971#issuecomment-855435409
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Those are the tests that use `create_machine` without also providing a `startCommand`:

```console
nixos/tests/installer.nix
99:      def create_machine_named(name):
100:          return create_machine({**default_flags, "name": name})
138:      machine = create_machine_named("boot-after-install")
196:      machine = create_machine_named("rebuild-switch")
216:      machine = create_machine_named("boot-after-rebuild-switch")
226:      machine = create_machine_named("clone-default-config")
246:      machine = create_machine_named("clone-alternate-config")
```

```console
$ rg -C3 'create_machine' nixos/tests/hibernate.nix
68-  testScript =
69-    ''
70-      def create_named_machine(name):
71:          return create_machine(
72-              {
73-                  "qemuFlags": "-cpu max ${
74-                    if system == "x86_64-linux" then "-m 1024"
```

```console
$ rg -C3 'create_machine' nixos/tests/boot.nix
29-        nodes = { };
30-        testScript =
31-          ''
32:            machine = create_machine(${machineConfig})
33-            machine.start()
34-            machine.wait_for_unit("multi-user.target")
35-            machine.succeed("nix verify -r --no-trust /run/current-system")
--
69-        name = "boot-netboot-" + name;
70-        nodes = { };
71-        testScript = ''
72:            machine = create_machine(${machineConfig})
73-            machine.start()
74-            machine.wait_for_unit("multi-user.target")
75-            machine.shutdown()
```

What should we do about them? Those seem legacy ways, whereas most of `nixpkgs` seems to make use of some sort of testing instrumentation or nix-native ways of configuring the start scripts.

We could try to reduce the complexity of the testing driver subsystem and should not leave thing leaking into it's API.
