From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Sun, 15 Aug 2021 15:35:40 +0000
Message-ID: <112921.c899068150@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-899068150
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuuyins unfortunately I am stuck at a point where Bazel complains about unspecified targets and I really have no idea how to debug the thing without taking a deeper dive into the query language or whatever else.

A quick rundown of my work so far:
- attempted to build on NixOS outside of Nix evaluation, by direct invocation of Bazel
- plugged-in Tweag-made rules for getting Nix-supplied binaries
- replaced CC, Rust, Python, Node and Yarn toolchains with binaries provided through Nix

Now, at this point all issues related to dynamic linking and whatnot seem to be fixed, and the build progresses well for a while until:
```
error: Error loading target specification: Could not find specification for target "". Use `--print target-list` for a list of built-in targets

ERROR: /home/tlopez/.cache/bazel/_bazel_tlopez/29596eeeaeb1c96a789bf8decf5825e8/external/io_bazel_rules_rust/cargo/cargo_build_script_runner/BUILD:3:13: output 'external/io_bazel_rules_rust/cargo/cargo_build_script_runner/libcargo_build_s\
cript_output_parser--359502323.rlib' was not created
ERROR: /home/tlopez/.cache/bazel/_bazel_tlopez/29596eeeaeb1c96a789bf8decf5825e8/external/io_bazel_rules_rust/cargo/cargo_build_script_runner/BUILD:3:13: Compiling Rust rlib cargo_build_script_output_parser (1 files) failed: not all output\
s were created or valid
```
and I swear, I have no clue what this means. I don't know if I got lost in something silly, or I have some methodological issue that prevents me from discovering the cause, or I have to blame the fact that I usually work on these things late at night, but I cannot get past this.

I am sorry to say that the last time I worked on this was on August 1st, then other things got in the way and I couldn't dedicate much time to solve the issue. Maybe I should really get back to it.

If you want to give it a try, I can send you the Bazel recipes that I came up with, so that you don't have to go through hell from the beginning. Mind you, I tried to build inside  a simple FHS environment as suggested by the NixOS wiki but to no avail. I don't know, maybe it's still  a viable approach, but I wanted to get a cleaner solution anyway.

One thing to note and that made me go a little crazy: the folks at Ankitects, for who knows what reason, use custom Bazel rules and a lot of precompiled binaries pulled directly from their own repos. And they are _not always_ a mirror of upstream rules. For example, their Rust ruleset comes with the persistent worker functionality that is their own addition (although their default build rule explicitly disables it). They make extensive use of replacement patterns to substitute upstream rules with their custom Bazel rule repos without changing the name, so it's not super obvious where the custom rules are actually used in stead of the upstream ones.

I hope someone well-versed in Bazel could help. I'll try to resume the efforts, sorry for the hiatus.

@ArdaXi tomorrow I will give a look at your approach. Maybe purging Bazel out of the way is a viable and most sane solution.

P.S. The error above is non-deterministic. If I launch the build multiple times, it errors out in different places.
