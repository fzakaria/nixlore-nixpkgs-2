From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Fri, 08 Jul 2022 12:33:52 +0000
Message-ID: <160061.c1178937443@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#issuecomment-1178937443
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should not invent yet another undiscoverable ad-hoc configuration mechanism

I agree with this part. One of the valuable lessons of NixOS is that a simple language intended for package management is powerful enough to support all configuration needs. By restricting the configuration system to a small but powerful set of primitives, being the Nix language, we have gained a system with a small core that provides a consistent paradigm for configuration that allows the interoperation of both highly capable modules (NixOS) and easy to use configurations (configuration.nix).

> the lack of a configuration mechanism in flakes

So one thing that NixOS teaches us is that function parameters, and by extension the attributes in them (`config.*`, etc) are suitable for configuration. We didn't need "configurable expressions" and we were better off without them, as their lack simplifies the language.

What are flake inputs if not parameters with defaults? The only thing about inputs that's really new is that their defaults come from a lock file, and this is great. As for the other aspects, they are a reinvention of concepts that already existed in the language, such as function application, but without interaction with critical other language features such as scoping.

What has happened is that in the name of standardization, we have let go of our ideal of a small language, and now we're starting to see the paradigm falling apart, in the form of a claim that "inputs" are not suitable for "configuration", whereas previously these were the same thing, interoperating in harmony with the rest of the language.

**A warning from the Java world**

To understand what Flakes are, we can decompose them into
 - a system for retrieving and locking dependencies
 - a set of CLI improvements
 - a dependency injection system

Dependency injection systems are the bread and butter of the Java world. These are systems that solve the "problem" of invoking the constructors of singleton-like objects and passing configuration parameters into them - ie exactly what flakes are doing. They have many frameworks to fulfill this task, but it is noteworthy that the Spring framework has gone full circle and reverted back to using _regular code_ for this purpose, albeit annotated code.

Both the sheer number of implementations and the reversal to regular code are indications that dependency injection is not solvable without the occasional need for a programming language to specify what goes where.

If the JVM enforced a single dependency injection framework (like Nix does with the hardcoded `call-flake.nix`), neither the experimentation with frameworks, nor the reversal to "inject it yourself" would have been possible.

It's not too late to simplify flakes. It's still experimental.

I regret not taking part in the discussions and early design in 2018. I did not foresee that Flakes would be as invasive or that its design wouldn't be improved much from what was presented at that NixCon. My hindsight is 20/20.
