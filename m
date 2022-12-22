From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Thu, 22 Dec 2022 11:05:15 +0000
Message-ID: <207187.c1362705031@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1362705031
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice. Could we call `_module.assertAndWarn` in the module system directly, so that assertions get triggered when evaluating the final `config`? (It seems like that's where assertions and warnings belong eventually)

This is actually hard, because assertions and warnings tend to add strictness.

 - We don't really know whether a `config` is supposed to be final or not. If it is final, we can add strictness, but otherwise it must remain lazy. Submodules tend not to be final, but even this is not a certainty, because the `evalModules` caller may interlink configurations.
 - We don't know which submodules are meant to be checked, and which ones should be ignored.
 - We don't yet have the means to find all the submodules and retrieve the assertions that are defined inside. We'd have to wire it through the type somehow, but types assume 1 return values, not a return value that must be split into two (`config` and `_module`)

For context, the discussion of such an attempt:
 - https://github.com/NixOS/nixpkgs/pull/97023
