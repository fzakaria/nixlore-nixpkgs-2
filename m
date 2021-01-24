From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda.withPackages: use GHC with ieee754 as default
Date: Sun, 24 Jan 2021 14:01:21 +0000
Message-ID: <110501.rc563297196@nixpkgs.nixlore.dev>
In-Reply-To: <110501.rc563289242@nixpkgs.nixlore.dev>
References: <110501@nixpkgs.nixlore.dev> <110501.rc563289242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110501#discussion_r563297196
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/agda.nix b/nixos/tests/agda.nix
> @@ -36,6 +36,8 @@ in
>          "cp ${hello-world} HelloWorld.agda"
>      )
>      machine.succeed("agda -l standard-library -i . -c HelloWorld.agda")
> +    # Check execution
> +    machine.succeed('test "$(./HelloWorld)" = "Hello World!"')

It doesn't make much of a difference. Using `assert` we also check that `./HelloWorld` returns 0. `test` only validates the output of `./HelloWorld`.

test:
```
machine: must succeed: test "$(./HelloWorld)" = "Hello World!"
machine: output:
error:
Traceback (most recent call last):
  File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 15, in <module>
  File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 422, in succeed
    raise Exception(
Exception: command `test "$(./HelloWorld)" = "Hello World!"` failed (exit code 1)
```
assert:
```
machine: must succeed: ./HelloWorld
(0.02 seconds)
error:
Traceback (most recent call last):
  File "/nix/store/0fhfz90b5vc4k4gsk0gd6rj88m7gllz5-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 15, in <module>
AssertionError: HelloWorld does not run properly
```
