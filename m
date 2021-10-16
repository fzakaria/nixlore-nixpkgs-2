From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Sat, 16 Oct 2021 17:20:57 +0000
Message-ID: <140994.rc730289671@nixpkgs.nixlore.dev>
In-Reply-To: <140994.rc729922609@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.rc729922609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r730289671
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iptables.nix b/nixos/tests/iptables.nix
> @@ -0,0 +1,14 @@
> [...]
> +in
> +{
> +  name = "iptables";
> +
> +  machine = { ... }: { };
> +
> +  testScript = ''
> +    machine.succeed("cp -r ${iptables.src} ~/src")

1. This is copied from src as the tests fail otherwise
```
vm-test-run-iptables> machine # [    4.456632] systemd[1]: Reached target Login Prompts.
vm-test-run-iptables> machine # Traceback (most recent call last):
vm-test-run-iptables> machine #   File "/nix/store/0ri7malpap864jvyralzi0d0hp34fw6v-source/iptables-test.py", line 387, in <module>
vm-test-run-iptables> machine #     main()
vm-test-run-iptables> machine #   File "/nix/store/0ri7malpap864jvyralzi0d0hp34fw6v-source/iptables-test.py", line 365, in main
vm-test-run-iptables> machine #     for i in os.listdir(EXTENSIONS_PATH)
vm-test-run-iptables> machine # FileNotFoundError: [Errno 2] No such file or directory: 'extensions'
vm-test-run-iptables> machine: output:
vm-test-run-iptables> Traceback (most recent call last):
vm-test-run-iptables>   File "/nix/store/7x2617vd3dar7506rsa08a28smk4y8n5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1096, in <module>
vm-test-run-iptables>     run_tests(interactive)
vm-test-run-iptables>   File "/nix/store/7x2617vd3dar7506rsa08a28smk4y8n5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 933, in run_tests
vm-test-run-iptables>     test_script()
vm-test-run-iptables>   File "/nix/store/7x2617vd3dar7506rsa08a28smk4y8n5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1092, in test_script
vm-test-run-iptables>     exec(testscript, symbols, None)
vm-test-run-iptables>   File "<string>", line 1, in <module>
vm-test-run-iptables>   File "/nix/store/7x2617vd3dar7506rsa08a28smk4y8n5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 482, in succeed
vm-test-run-iptables>     raise Exception(
vm-test-run-iptables> Exception: command `/nix/store/i1m8r7mv8h47wr850cdsxksy22lv6gsz-python3-3.9.6/bin/python /nix/store/0ri7malpap864jvyralzi0d0hp34fw6v-source/iptables-test.py` failed (exit code 1)
vm-test-run-iptables> cleaning up
vm-test-run-iptables> killing machine (pid 8)
vm-test-run-iptables> (0.00 seconds)
```
2. No reason will change this to `python3`
3. They test all the iptable commands in the files that end with `.t` in https://git.netfilter.org/iptables/tree/extensions
