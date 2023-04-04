From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: set version with buildFHSUserEnv argument instead of override
Date: Tue, 04 Apr 2023 05:36:25 +0000
Message-ID: <224589.c1495372695@nixpkgs.nixlore.dev>
In-Reply-To: <224589@nixpkgs.nixlore.dev>
References: <224589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224589#issuecomment-1495372695
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One (unexpected) thing that this PR changes is the name of output derivation from `anki-bin` to `anki`.

On `master`:

```console
$ nix-build -A anki-bin
/nix/store/lv302lybj5s39b5zpy6jfiprx54wcfxm-anki-bin-2.1.61
```

On this PR:

```console
$ nix-build -A anki-bin
/nix/store/n47h13j5amashcfimqq58w8r7gwfaw47-anki-2.1.61
```

The diff:

```console
$ nix-diff --color never /nix/store/lv302lybj5s39b5zpy6jfiprx54wcfxm-anki-bin-2.1.61 /nix/store/n47h13j5amashcfimqq58w8r7gwfaw47-anki-2.1.61
- /nix/store/lv302lybj5s39b5zpy6jfiprx54wcfxm-anki-bin-2.1.61:{out}
+ /nix/store/n47h13j5amashcfimqq58w8r7gwfaw47-anki-2.1.61:{out}
• The environments do not match:
    name=←anki-bin-2.1.61←→anki-2.1.61→
```

My opinion is that this is okay, although it is a little unfortunate that https://github.com/NixOS/nixpkgs/pull/218162 changed the name of the derivation to `anki-bin`, and now this PR changes it back to `anki`.  

Ideally, `buildFHSUserEnv` should have an easy way to set the derivation name separate from the binary name.

If we absolutely want to keep the derivation name `anki-bin`, then I'd suggest we just close this PR for now, and leave the anki-bin derivation as-is until someone comes along and improves `buildFHSUserEnv` a little.
