From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Mon, 13 Mar 2023 16:59:00 +0000
Message-ID: <219352.c1466530304@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1466530304
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you run another test framework in the integration test driver?

Yes ([Cypress tests](https://www.cypress.io/) if you are curious).

> It seems like you tried to build this using the methods (succeed etc.) that are meant to represent test cases and not whole tests.

The way I see it (keeping in mind that I am rather new to `nixosTest` :sweat_smile: ), `nixosTest` contains several features:
1. describe an infrastructure (several NixOS VMs, a.k.a. nodes)
2. create that infrastructure (pop the well-configured QEMU VMs) and destroy it at the end
3. infrastructure API: `start_all()`, `wait_XXX()` family of functions, etc.
4. test API: `succeed()`, `execute()`, etc.

I use `nixosTest` for 1, 2 and 3, but I don't really care for 4. I want to call whatever builder/test framework I want instead on a particular VM, see the output as it comes, and fail if the return code is not `0`.

If I am misusing `nixosTest` (as in, "great if it works for your use case, but we don't actively support that"), then I guess we can close this issue; I will use the `>&2` trick and hope it does not break in future updates :smile: 

> It feels like you would want to create some kind of class that gets a process running in the background and connects the outputs to sockets/files/TCP streams and watches them. I would argue that that is functionality that can be on top of the driver, not inside the driver. Does this make sense?

If you are talking about creating a Python class and whatnot, I definitely don't want to do that in my repo, as much as possible :sweat_smile: I just want to run shell commands that trigger my test suite; I have no opinion on **how** this would be implemented though :neutral_face:
