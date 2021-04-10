From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add Elixir configuration settings format
Date: Sat, 10 Apr 2021 15:54:22 +0000
Message-ID: <119049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119049
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds support for the Elixir [Config] settings format, to be used in

This PR adds a few "features" on top of of `pkgs.formats`, and so the design is open for discussion. There are some unresolved questions (like displaying special values in the manual), but this is what I would consider an MVP. This was tested locally by building a Mobilizon NixOS module, which I plan to upstream once this PR is merged.

Here's the gist of why I think adding a `lib` on top of a format was needed (taken from the comment in the `formats.nix` file):

Most Elixir project are configured using the [Config] Elixir DSL.

Since Elixir has more types than Nix, we need a way to map Nix types to
more than 1 Elixir type. To that end, this format provides its own library,
and its own set of types.

To be more detailed, a Nix attribute set could correspond in Elixir to a
[Keyword list] (the more common type), or it could correspond to a [Map].

A Nix string, could correspond to in Elixir to a [String] (also called
"binary"), an [Atom], or a list of chars (usually discouraged).

A Nix array could correspond in Elixir to a [List] or a [Tuple].

Some more types exists, like records, regexes, but since they are less used,
we can leave the `mkRaw` function as an escape hatch.

[Config]: <https://hexdocs.pm/elixir/Config.html>
[Keyword list]: <https://hexdocs.pm/elixir/Keyword.html>
[Map]: <https://hexdocs.pm/elixir/Map.html>
[String]: <https://hexdocs.pm/elixir/String.html>
[Atom]: <https://hexdocs.pm/elixir/Atom.html>
[List]: <https://hexdocs.pm/elixir/List.html>
[Tuple]: <https://hexdocs.pm/elixir/Tuple.html>

Pinging @Infinisil for his awesome work on RFC42 and the `formats.nix` file, and @NixOS/beam

Another somewhat related change, is sanitizing `:` in configuration variable links of the manual, since it is quite common in Elixir configurations.

I also added myself to the BEAM team, if you'll have me

There are two TODOs that I don't know yet how to solve:

- Special Elixir values doesn't show up nicely in the documentation (they show up as `{ value = ...; _elixirType = ...; }`
- Lots of Elixir options contains `:` or `.` in them, it would be nice to quote those values in the manual, right now `foo.bar.baz` and `foo."bar.baz"` are displayed the same way which can be very confusing.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119049
base-commit: c3d5c36e4ca963b9ee51ba4dc8fb9ff4993ca3c9
