From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Tue, 17 Aug 2021 21:11:22 +0000
Message-ID: <125992.rc690726244@nixpkgs.nixlore.dev>
In-Reply-To: <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev> <125992.patch.db614e11d672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#discussion_r690726244
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -978,6 +977,37 @@ def subtest(name: str) -> Iterator[None]:
> [...]
> +def test_symbols() -> Dict[str, Any]:
> +
> +    general_symbols = _test_symbols()
> +
> +    machine_symbols = {m.name: machines[idx] for idx, m in enumerate(machines)}
> +    print(
> +        "Available Symbols:\n    "
> +        + ", ".join(map(lambda m: m.name, machines))

I don't find the message really clear for the test `simple.nix`:
```
Available Symbols:
    machine
    -------
    os, log, machines, start_all, create_machine, test_script, subtest, serial_stdout_off, serial_stdout_on
```
It's not obvious what `machine` is (moreover it looks like a title:/).

What about something such as:
```
additional exposed symbols:
    machine,
    start_all, test_script, machines, log, os, create_machine, subtest, serial_stdout_on, serial_stdout_off
```

I sorted items in the `general_symbols` dict definition (dict are sorted since python3.7) to start with most used symbols (totally arbitrary).
