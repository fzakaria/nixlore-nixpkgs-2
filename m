From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] grafanaPlugins: updates
Date: Sat, 14 Oct 2023 02:23:31 +0000
Message-ID: <260979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260979
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

### grafana-clickhouse-datasource: 3.1.0 -> 3.3.0

https://github.com/grafana/clickhouse-datasource/compare/v3.1.0...v3.3.0

* 3.2.0
  * Add timeInterval_ms macro to allow higher precision queries on DateTime64 columns.
  * Ensure databases, tables, and columns are escaped correctly.
  * Fix conditionAll handling.
  * Fix support for ad-hoc regexp filters: =~, !~
  * Do not create malformed adhoc filters. invalid values will be ignored.
  * Fix auto formatting by reverting to table correctly.
  * Fix parsing of numeric configuration values in yaml file.
* 3.3.0
  * Support Point geo data type.
  * Fix timeInterval_ms macro.
  * Fix Table summary and Parts over time panels in Data Analysis dashboard.

### grafana-clock-panel: 2.1.2 -> 2.1.3

https://github.com/grafana/clock-panel/compare/v2.1.2...v2.1.3

* 2.1.3
  * [Add option for monofont](https://github.com/grafana/clock-panel/commit/33b630b2bf8dd1374587c010533ee3666a7cde5c)
  * [Split big ClockPanel component into smaller components](https://github.com/grafana/clock-panel/commit/876bae7ac50581a71a3203ac8cf1fd5207d09b38)
  * [Migrate clock panel to a react functional component](https://github.com/grafana/clock-panel/commit/68165be44b09342423783afb5956dba25a5d50fd)
  * [Avoid unnecessary margin-bottom](https://github.com/grafana/clock-panel/commit/2624f48806f8f96f192ddca48c7695bc2ca28f93)

### grafana-polystat-panel: 2.0.4 -> 2.1.4

* 2.0.5
  * Fix for bug in migrations when upgrading plugin
  * Fix for global override editor displays wrong column
  * Fix for low-risk XSS in composite animations
* 2.0.6
  * Add Font Selector for rendered text. The new default is Inter, and migrations will auto-switch to this new font.
    * Additional fonts are available, and the auto-scalar will adjust for differences
    * Tooltips also can have separate fonts
  * Adds option to toggle tooltip columns
* 2.0.7
  * Fixes metric hint errors when using overrides and composites
* 2.0.8
  * Adds support for additional metric hints depending on the structure of the frames received.
* 2.0.9
  * Fixes multi-select templated composite bug
  * Enhances metric hints for composites and overrides to cover more dataframe options
* 2.1.0
  * Fixes tooltips being left behind when mousing out of panel in G10
  * Switched to react-tooltips vs tippyjs and leveraging UI Portal component
  * Performance improved due to dynamic generation of tooltips vs pre-creation
  * Tooltip now follows theme
* 2.1.1
  * Fixes display limit bug
  * Fixes performance issues with G10
* 2.1.2
  * Allow display limit of 0 for unlimited polygons
* 2.1.3
  * Bump to Node 18
  * Update package
  * Fix for SQL result processing
  * Fix for tooltip crashing
  * NEW: Global Regex Aliasing for composites
* 2.1.4
  * Fix tooltips being displayed from wrong panel
  * Fix ellipses showing when they are not needed
  * Fix alignment based on shape
  * When autoSizeRows or autoSizeColumns are disabled, the placement will be centered based on actual number of polygons rendered
  * NEW: Clickthrough target can be customized, allowing better behavior in Scene-based apps. Set "open in new tab" to off to use this new setting.

### grafana-worldmap-panel: 1.0.3 -> 1.0.6

This panel is deprecated in favour of the Grafana-bundled geomap panel.

* 1.0.4
  * Validate legend colors
  * Add Geomap migration warning and button to options menu
* 1.0.5 (not published)
* 1.0.6
  * Fixes CSS path issue

### redis-datasource: 2.1.1 -> 2.2.0

* 2.1.2
  * Fix issue connecting to Redis 7 cluster instances
* 2.2.0
  * Add [FT.SEARCH](https://redis.io/commands/ft.search/) command to datasource
  * Added GROUPBY argument to [TS.MRANGE](https://redis.io/commands/ts.mrange/) command
  * Adding new aggregators for TS.MRANGE/TS.RANGE

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/260979
base-commit: f2d82acf95c001ed89a7b103f3e6b1b90b1c68b8
