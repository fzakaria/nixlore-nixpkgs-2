From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphviz: 2.47.2 -> 2.47.3
Date: Wed, 07 Jul 2021 16:56:41 +0000
Message-ID: <129560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129560
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This notably fixes https://forum.graphviz.org/t/assert-sz-2-in-convertsptoroute/689/4 which I was experiencing via (with a reproducing DOT file, I included it below):
```bash
dot -Goverlap=prism -Gsplines=ortho bonk.dot -T svg > bonk.svg
```
I confirmed this fixes the issue.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## Reproduction of bug

REPRO
```dot
digraph {
    0 [ label = "Extension", shape = "cylinder"]
    1 [ label = "enum custom_types::generic_enum::SomeValue", penwidth = 0, style = "filled", fillcolor = "#C9A7C8", weight = 5, shape = "oval"]
    2 [ label = "type custom_types::hstore_clone::RustStore", penwidth = 0, style = "filled", fillcolor = "#AE9BBD", weight = 5, shape = "oval"]
    3 [ label = "type custom_types::fixed_size::FixedF32Array", penwidth = 0, style = "filled", fillcolor = "#AE9BBD", weight = 5, shape = "oval"]
    4 [ label = "type custom_types::complex::Animals", penwidth = 0, style = "filled", fillcolor = "#AE9BBD", weight = 5, shape = "oval"]
    5 [ label = "fn custom_types::generic_enum::get_some_value_name", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    6 [ label = "interal type alloc::string::String", shape = "plain"]
    7 [ label = "fn custom_types::hstore_clone::rstore_table", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    8 [ label = "fn custom_types::hstore_clone::rstore_size", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    9 [ label = "interal type i64", shape = "plain"]
    10 [ label = "fn custom_types::hstore_clone::rstore_remove", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    11 [ label = "fn custom_types::hstore_clone::rstore_get", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    12 [ label = "interal type core::option::Option<alloc::string::String>", shape = "plain"]
    13 [ label = "fn custom_types::hstore_clone::rstore_put", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    14 [ label = "fn custom_types::hstore_clone::rstore", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    15 [ label = "fn custom_types::hstore_clone::ruststore_out", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    16 [ label = "interal type &std::ffi::c_str::CStr", shape = "plain"]
    17 [ label = "fn custom_types::hstore_clone::ruststore_in", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    18 [ label = "fn custom_types::fixed_size::fixedf32array_add", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    19 [ label = "fn custom_types::fixed_size::fixedf32array_distance", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    20 [ label = "interal type f64", shape = "plain"]
    21 [ label = "fn custom_types::fixed_size::fixedf32array_out", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    22 [ label = "fn custom_types::fixed_size::fixedf32array_in", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    23 [ label = "fn custom_types::complex::add_animal", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    24 [ label = "interal type i32", shape = "plain"]
    25 [ label = "fn custom_types::complex::make_animals", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    26 [ label = "interal type pgx::datum::array::Array<alloc::string::String>", shape = "plain"]
    27 [ label = "interal type pgx::datum::array::Array<i32>", shape = "plain"]
    28 [ label = "fn custom_types::complex::known_animals", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    29 [ label = "fn custom_types::complex::animals_out", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    30 [ label = "fn custom_types::complex::animals_in", penwidth = 0, style = "filled", fillcolor = "#ADC7C6", weight = 4, shape = "box"]
    0 -> 1 [ color = "gray"]
    0 -> 2 [ color = "gray"]
    0 -> 3 [ color = "gray"]
    0 -> 4 [ color = "gray"]
    0 -> 23 [ color = "gray"]
    4 -> 23 [ color = "black"]
    6 -> 23 [ color = "black"]
    24 -> 23 [ color = "black"]
    4 -> 23 [ dir = "back", color = "black"]
    0 -> 28 [ color = "gray"]
    4 -> 28 [ dir = "back", color = "black"]
    0 -> 13 [ color = "gray"]
    2 -> 13 [ color = "black"]
    6 -> 13 [ color = "black"]
    6 -> 13 [ color = "black"]
    2 -> 13 [ dir = "back", color = "black"]
    0 -> 15 [ color = "gray"]
    2 -> 15 [ color = "black"]
    16 -> 15 [ color = "black"]
    0 -> 30 [ color = "gray"]
    16 -> 30 [ color = "black"]
    4 -> 30 [ dir = "back", color = "black"]
    0 -> 21 [ color = "gray"]
    3 -> 21 [ color = "black"]
    16 -> 21 [ color = "black"]
    0 -> 17 [ color = "gray"]
    16 -> 17 [ color = "black"]
    2 -> 17 [ dir = "back", color = "black"]
    0 -> 18 [ color = "gray"]
    3 -> 18 [ color = "black"]
    3 -> 18 [ color = "black"]
    3 -> 18 [ dir = "back", color = "black"]
    0 -> 14 [ color = "gray"]
    6 -> 14 [ color = "black"]
    6 -> 14 [ color = "black"]
    2 -> 14 [ dir = "back", color = "black"]
    0 -> 11 [ color = "gray"]
    2 -> 11 [ color = "black"]
    6 -> 11 [ color = "black"]
    12 -> 11 [ color = "black"]
    0 -> 29 [ color = "gray"]
    4 -> 29 [ color = "black"]
    16 -> 29 [ color = "black"]
    0 -> 22 [ color = "gray"]
    16 -> 22 [ color = "black"]
    3 -> 22 [ dir = "back", color = "black"]
    0 -> 25 [ color = "gray"]
    26 -> 25 [ color = "black"]
    27 -> 25 [ color = "black"]
    4 -> 25 [ dir = "back", color = "black"]
    0 -> 19 [ color = "gray"]
    3 -> 19 [ color = "black"]
    3 -> 19 [ color = "black"]
    20 -> 19 [ color = "black"]
    0 -> 8 [ color = "gray"]
    2 -> 8 [ color = "black"]
    9 -> 8 [ color = "black"]
    0 -> 7 [ color = "gray"]
    2 -> 7 [ color = "black"]
    6 -> 7 [ color = "black"]
    6 -> 7 [ color = "black"]
    0 -> 10 [ color = "gray"]
    2 -> 10 [ color = "black"]
    6 -> 10 [ color = "black"]
    2 -> 10 [ dir = "back", color = "black"]
    0 -> 5 [ color = "gray"]
    1 -> 5 [ color = "black"]
    6 -> 5 [ color = "black"]
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129560
base-commit: 983d8f1e258c732fcaee8822f8b107c26a3683a3
