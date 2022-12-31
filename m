From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Sat, 31 Dec 2022 23:27:37 +0000
Message-ID: <208478.c1368293582@nixpkgs.nixlore.dev>
In-Reply-To: <208478@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#issuecomment-1368293582
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at this again, I'd say you do actually address the other utilities implicitly in the new section on bootstrap goals. I just wanted to be sure that we knew where they should come from. The goals sound good to me. Maybe add some justification like "These goals ensure the final stdenv has been built exclusively by packages available in the final stdenv so that compiler versions and environments etc. are consistent". That at least is how I understand the goals.

I think I get what you say. I added the following blurb:

```
# These goals ensure that final packages and final stdenv are built
# exclusively using nixpkgs package definitions and don't depend
# on bootstrapTools (via direct references or via inclusion
# of copied code of generated code by bootstrapTools).
```

I think we are on the same page, but just in case I'll try to explain myself a bit.

I did not include your definition as is because (AFAIU) there is a fundamental problem of bootstrap process that has to be solved by pulling package definitions from non-final stdenv:

- most of `pkgs` depends on `stdenv` (by literally depending on things like `gcc` from `stdenv`)
- `stdenv` depends on `pkgs` (version of `gcc` from previous stage of `stdenv`)

To untie this infinitely unfolding cycle final `stdenv` stage overrides some of normal package definitions to refer to package definitions of previous `stdenv`. This make latest `stdenv` to use non-vanilla package definitions.

The final result is morally equivalent to your phrasing: "final stdenv has been built exclusively by packages available in the final stdenv". But mechanically we do it the other way around: we declare that previous (`stage4` instance) is good enough and untied enough from `bootstrapTools` to declare it final and copy some of it's reference into `final` stdenv as is. While in reality it's built from various `stdenv` iterations. We expect them to be the same if we add more rebuild iterations, but we can't easily ensure it's always true.

Thus the more vague wording around the goals.

I hope I did not make things worse with this brain dump.

> Is there any mechanical way to check that those those goals are met? I think the `allowedRequisites` and `disallowedRequisites` will ensure point 1 is not violated by accident (though we currently violate it deliberately using `cp`; checking hashes should catch that). I'm not sure if there's a way to do point 2 except by manual inspection, and I'm not immediately sure what to look for.

I don't think there is a good way to detect even our current `libgcc_s.so` hack :( It does not have a hash within that refers to a /nix/store path. The only hints are stale `RUNPATH` entries to nuked references and old compiler ID  in `.notes` sections. Both would be absent if we were a bit more eager removing these optional bits when we build `bootstrapTools` seed tarball.

`cp` is hard to detect reliably in general: for contentAddressed builds it's natural when produced binaries are identical to binaries produced on previous steps.

> Can you put the command to generate that list in the comments too? That looks very helpful.

Sounds good. Added.
