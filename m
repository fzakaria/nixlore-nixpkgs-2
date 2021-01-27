From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 27 Jan 2021 14:24:54 +0000
Message-ID: <100655.c768319840@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-768319840
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smcv, I have a question about the process you just described. Is the content of the host's `ld.so.cache` used at all? From your explanation just now, it seems that it checks for its location, so as to know where to bind soldier's cache, but doesn't use it to find the subset of host libraries. If that is the case, then I, and possibly others here, have got this wrong.

Additionally, I've thought of a possibility, but I'm unsure if it's against NixOS's design, so I'll ask @jonringer about it. As I understand, nix glibc doesn't read typical `/etc/ld.so.cache` because it also needs to work on OSs that have an impure cache on that path. Instead, we hard-code the out folder, so `/nix/store/(out folder)/etc/ld.so.cache`. However, we never put any cache in that path. So, would it be bad if we hard-code another mostly non-existent path, but one that pressure-vessel could put something into? As a suggestion, `/run/current-system/sw/etc/ld.so.cache`. This is a descendant of the path in which we piece the NixOS system together, so if a host cache is needed (in which case the answer my previous question is "yes, it is used"), we can even put one there with the graphics libraries, which are impure anyway, right?

I haven't done any testing on this yet; I wanted to ask before starting, so as to not end up with a solution that cannot be merged. I'll begin now, and stop depending on the answer. However, I think this may get us further.
