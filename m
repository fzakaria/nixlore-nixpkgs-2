From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.mosquitto: disable type checking
Date: Tue, 05 Jul 2022 12:28:40 +0000
Message-ID: <180218.c1175002319@nixpkgs.nixlore.dev>
In-Reply-To: <180218@nixpkgs.nixlore.dev>
References: <180218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180218#issuecomment-1175002319
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The type error occurs because we're trying to create a list from return values of functions that don't return a value. A minimal reproducible example is

```python
def noreturn() -> None:
    pass

l = [noreturn()]
```
Type checking with `mypy` leads to the same error.

Flattening the lists in the test to something like
```python
parallel(
    lambda: client1.succeed(subscribe("-i 3688cdd7-aa07-42a4-be22-cb9352917e40", "reader")),
    lambda: server.wait_for_console_text("3688cdd7-aa07-42a4-be22-cb9352917e40"),
    lambda: client2.succeed(publish("-m test", "writer"))
)
```
solves the type error and the test succeeds, but I don't know if this introduces some subtle unintended changes to the inner workings of the test.
