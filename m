From: "chrislawso" <chrislawso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: komodo: native package omits the web UI; core defaults to /app/ui and returns 404 at /
Date: Sun, 13 Dec 2026 20:45:39 +0000
Message-ID: <602018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602018
X-GitHub-Login: chrislawso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

## Body

### Summary

The native `pkgs.komodo` package (2.3.4 in the current `nixos-unstable` input)
installs the `core`, `km`, and `periphery` binaries, but not the Komodo Core web
UI. The `core` binary defaults `ui_path` to `/app/ui` and serves the UI as a
static fallback. With the native package, `GET /version` works, but `GET /`
returns `404` and the log warns that `/app/ui/index.html` is missing.

The upstream Docker images build the UI with Node/Yarn and copy `ui/dist` to
`/app/ui`. The Nix package does not perform that step. I would like to confirm
whether this is intentional, and what the recommended way is to add the UI to a
custom package or to the nixpkgs package.

### Environment

- NixOS 27.05 (container), nixpkgs `nixos-unstable`
- `pkgs.komodo` 2.3.4
- `core` binary from
  `/nix/store/q23zyvgypp9jnnv2ajfx1r9lx3xi3vda-komodo-2.3.4/bin/core`
- MongoDB 7.0.14 on `127.0.0.1:27018` (official Linux tarball; the nixpkgs
  MongoDB build failed on this host with GCC 16, which is a separate issue)

### Steps to reproduce

### Steps to reproduce
```sh
nix build --no-link --print-out-paths nixpkgs#komodo

out=$(nix build --no-link --print-out-paths nixpkgs#komodo | tail -1)
find "$out" -maxdepth 3 -type f -o -type l | sort
find "$out" -iname '*ui*' -o -iname 'index.html' -o -iname 'assets'
```
Observed output tree:
```text
/nix/store/q23zyvgypp9jnnv2ajfx1r9lx3xi3vda-komodo-2.3.4/bin/core
/nix/store/q23zyvgypp9jnnv2ajfx1r9lx3xi3vda-komodo-2.3.4/bin/km
/nix/store/q23zyvgypp9jnnv2ajfx1r9lx3xi3vda-komodo-2.3.4/bin/periphery
```
There is no `ui/`, `index.html`, or `assets/` in the package.

Run core with a MongoDB instance and a deliberately empty UI path:
```sh
KOMODO_DATABASE_ADDRESS=127.0.0.1:27018 \
KOMODO_PORT=9120 \
KOMODO_BIND_IP=127.0.0.1 \
KOMODO_UI_PATH=/tmp/komodo-ui-empty \
KOMODO_PRIVATE_KEY=file:/tmp/komodo-core/core.key \
KOMODO_REPORTING_PRIVATE_KEY=file:/tmp/komodo-core/reporting.key \
KOMODO_JWT_SECRET=test-jwt-secret \
"$out/bin/core"
```
Observed:
```text
WARN Failed to create ETag header for index.html, using 'Cache-Control: no-cache'
     | Failed to read static UI index.html for content hash: No such file or directory (os error 2)
INFO Server starting on http://127.0.0.1:9120
```
```text
GET /version -> 200
body: 2.3.4

GET / -> 404
body: (empty)
```
As a control, create a fake UI:
```sh
mkdir -p /tmp/komodo-ui-fake
printf '<html><body>FAKE KOMODO UI</body></html>\n' \
  > /tmp/komodo-ui-fake/index.html
```
Restart core with `KOMODO_UI_PATH=/tmp/komodo-ui-fake`. Observed:
```text
GET /version -> 200
body: 2.3.4

GET / -> 200
body: <html><body>FAKE KOMODO UI</body></html>
```
So the core serves whatever static UI is at `ui_path`; the native package simply
does not provide the real UI bundle.

### Evidence from the package and upstream source

Nix package:

- <https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ko/komodo/package.nix>

The derivation is `rustPlatform.buildRustPackage` with only `pkg-config` and
`openssl` as build inputs. It has no Node/Yarn build and no `ui/dist` copy:
```nix
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "komodo";
  version = "2.3.4";
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ openssl ];
  # ...
  postInstall = ''
    rm -f $out/bin/xtask
  '';
})
```
Core default:

- <https://github.com/moghtech/komodo/blob/v2.3.4/client/core/rs/src/entities/config/core.rs>
```rust
/// The path to the built ui folder.
#[serde(default = "default_ui_path")]
pub ui_path: String,
```
```rust
fn default_ui_path() -> String {
  "/app/ui".to_string()
}
```
Core static fallback:

- <https://github.com/moghtech/komodo/blob/v2.3.4/bin/core/src/api/mod.rs>
```rust
.fallback_service(serve_static_ui(
  &config.ui_path,
  config.ui_index_force_no_cache,
))
```
Upstream Docker build:

- <https://github.com/moghtech/komodo/blob/v2.3.4/bin/core/aio.Dockerfile>
```dockerfile
FROM node:22.12-alpine AS ui-builder
WORKDIR /builder
COPY ./ui ./ui
COPY ./client/core/ts ./client
RUN cd client && yarn && yarn build && yarn link
RUN cd ui && yarn link komodo_client && yarn && yarn build

# ...
COPY --from=ui-builder /builder/ui/dist /app/ui
```
The single-arch Dockerfile does the same at
<https://github.com/moghtech/komodo/blob/v2.3.4/bin/core/single-arch.Dockerfile>.

The UI package scripts are at
<https://github.com/moghtech/komodo/blob/v2.3.4/ui/package.json>:
```json
{
  "scripts": {
    "build": "tsc && vite build",
    "build-client": "cd ../client/core/ts && yarn && yarn build && yarn link"
  },
  "packageManager": "yarn@1.22.22+sha512..."
}
```
The only NixOS module in nixpkgs is for the periphery:

- <https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/admin/komodo-periphery.nix>

There is no `services.komodo-core` module.

### Minimal reproducer
```nix
### Steps to reproduce


nix build --no-link --print-out-paths nixpkgs#komodo

out=$(nix build --no-link --print-out-paths nixpkgs#komodo | tail -1)
find "$out" -maxdepth 3 -type f -o -type l | sort
find "$out" -iname '*ui*' -o -iname 'index.html' -o -iname 'assets'


Observed output tree:


/nix/store/q23zyvgypp9jnnv2ajfx1r9lx3xi3vda-komodo-2.3.4/bin/core
/nix/store/q23zyvgypp9jnnv2ajfx1r9lx3xi3vda-komodo-2.3.4/bin/km
/nix/store/q23zyvgypp9jnnv2ajfx1r9lx3xi3vda-komodo-2.3.4/bin/periphery


There is no `ui/`, `index.html`, or `assets/` in the package.
```
### Expected behaviour

expected  `ui/`, `index.html`, or `assets/` in the package.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

### Questions

1. Is the missing UI in `pkgs.komodo` intentional, or is it a known packaging
   gap? I could not find an existing issue that documents it.

2. Is there an official prebuilt UI artifact or npm package that a Nix package
   should consume? If not, is the canonical build still:

   ```sh
   cd client && yarn && yarn build && yarn link
   cd ../ui && yarn link komodo_client && yarn && yarn build
   ```
3. Which Nix build mechanism do you recommend for this UI: `buildNpmPackage`,
   the Yarn hooks (`yarnConfigHook`, `yarnBuildHook`, `fetchYarnDeps`), or a
   hand-written derivation? The UI uses Yarn 1.22.22 and Node 22.12 in the
   Dockerfile.

4. Does the UI build require the TypeScript client (`client/core/ts`) to be
   built and linked first, or are the checked-in `ui/public/client` files
   sufficient? Are any files generated by `cargo xtask` or
   `generate_types.mjs` required?

5. Does the UI build need network access, Git metadata, or any other generated
   input? A Nix sandbox build must be offline.

6. Can `KOMODO_UI_PATH` point at a read-only Nix store path such as
   `$out/share/komodo/ui`? Core only seems to serve the files, but I would like
   to confirm it does not need to write to the UI directory. Is
   `ui_write_disabled` relevant to this?

7. Would you prefer the UI to be:

   - installed into the same `komodo` output at `$out/share/komodo/ui`,
   - exposed as `passthru.ui` / a separate `komodo-ui` output, or
   - left as a separate package that users set via `KOMODO_UI_PATH`?

8. Is a `services.komodo-core` NixOS module planned? If not, would a minimal
   module with `package`, `port`, `bindIp`, `database`, `uiPath`, `settings`,
   and `EnvironmentFile` be welcome? I can attempt a PR.

9. The upstream Docker image also installs Deno and preloads
   `jsr:@std/yaml` and `jsr:@std/toml` for actions. The native package does not
   include Deno. Is Deno required for core actions, and should a native package
   add it? If so, what is the recommended way to preload the Deno dependencies
   offline?

### Proposed direction

If the UI can be built offline, a minimal change would be:

1. Add a `komodo-ui` derivation that builds `client/core/ts` and `ui`.
2. Install the result at `$out/share/komodo/ui`.
3. Set `KOMODO_UI_PATH` in a core service/module, or document it.
4. Add `passthru.ui` so users can reference the UI path.
5. Add a `services.komodo-core` module or document a systemd example.

I am happy to test a branch and submit a PR, but I would like to confirm the
intended packaging shape first so the change does not conflict with maintainer
plans.

### Additional context

- The core binary also defaults its private key to `file:/config/keys/core.key`
  and creates `/config/keys/core.key` / `core.pub` on first start. A native
  service needs a writable `/config` or an explicit `KOMODO_PRIVATE_KEY`.
- Core defaults its port to `9120`, which can conflict with other local
  services. A module should expose `port` and `bindIp`.
- The current nixpkgs test only covers `komodo-periphery`.

Thank you for any pointers. If this belongs in the Komodo upstream tracker
instead of nixpkgs, please let me know and I will move it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8-2-pve, NixOS, 27.05 (Axolotl), 27.05.20261129.e713fda`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/br706si4f8pzjms39n16gnwfbr6qmika-source`

### Notify maintainers

@ChanningHe, @r17x

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602018
