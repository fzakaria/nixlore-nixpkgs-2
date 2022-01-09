From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Safe and readable ExecStart for systemd proposal
Date: Sun, 09 Jan 2022 11:10:02 +0000
Message-ID: <154123.c1008276893@nixpkgs.nixlore.dev>
In-Reply-To: <154123@nixpkgs.nixlore.dev>
References: <154123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154123#issuecomment-1008276893
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I would like to avoid is a UI where we have `serviceConfig.ExecStart` and `execStarts` where both accept a different format.

It wouldn't be the only module that provides both a high-level(-ish) interface and a low level one. I agree that this phenomenon can cause confusion and I think the best means we currently have to mitigate this, is to migrate code and documentation to the new way, so the redundant low-level variation can be forgotten. Alternatively, our linters could warn when they see the token `ExecStart`, `ExecStartPre`, etc.

> To stay true to our currently principles

The principles must be different for low-level and high-level interfaces. We should have both and prefer to use high-level when possible.

> Perhaps we should call it startScripts

I'm not opposed to a different name, but I don't see how we can capture the distinction between `ExecStart`, `ExecStartPre`, etc. with this name.
It also doesn't convey that they're not quite scripts.

I suppose we could have a cascade of interfaces to the unit file:

 - High-level conveniences like `script`.
 - Custom / somewhat high-level representation of specific unit fields: `wants`, `execStart`
 - Low-level; right down to the file: `serviceConfig.*`

> What is the gain of the args/argv separation

Convey that these aren't bash statements, let alone shell scripts.

Script functionality *could* be added, to the submodule, as an alternative to `exe` with `args`, but this requires coming up with a way to get the `%` substitution values into the script. This is entirely feasible, but perhaps better scoped out at first.
