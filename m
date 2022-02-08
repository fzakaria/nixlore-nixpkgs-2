From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] nixos/matrix-synapse: migrate to rfc42 settings and formatter
Date: Tue, 08 Feb 2022 12:09:41 +0000
Message-ID: <158605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158605
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update the module to use RFC42-style settings and formatters.

### Migrations looks messy, but really isn't
For the most part options can be just moved into the `settings` attribute set, so migrations should still be fairly easy. Of course a proper changelog entry will cover the migration bits.

It looks a bit messy with all the `mkRemovedOptionModule` imports, but the module just advertises an enormous amount of options. I tried to use `mkRenamedOptionModule`, but that is not compatible with submodules (cf. https://github.com/NixOS/nixpkgs/issues/96006).

### Removed options
I'm also removing a number of options that synapse doesn't even support anymore. And due to their lax config validation they never even complained about that.

### Scope of advertised opotions
I'm also removing a number of options that are overly specific and expand the module beyond what the average joe would ever use. This is a freeform type now, so people can still set all the custom options they've ever dreamed of. In fact, if possible, I'd cull even more options still.

### Resulting configuration
The rendered configurations of the matrix-synapse test look like this:

sqlite3
<pre>
app_service_config_files: []
database:
  args:
    database: /var/lib/matrix-synapse/homeserver.db
  name: sqlite3
dynamic_thumbnails: false
enable_metrics: false
enable_registration: false
listeners:
- bind_addresses:
  - 0.0.0.0
  port: 8448
  resources:
  - compress: true
    names:
    - client
  - compress: false
    names:
    - federation
  tls: true
  type: http
  x_forwarded: true
log_config: /var/lib/matrix-synapse/log_config.yaml
max_image_pixels: 32M
max_upload_size: 50M
media_store_path: /var/lib/matrix-synapse/media_store
pid_file: /run/matrix-synapse.pid
presence:
  enabled: false
report_stats: false
server_name: serversqlite
signing_key_path: /var/lib/matrix-synapse/homeserver.signing.key
tls_certificate_path: /nix/store/hf0blv27r0b04w9qr3qnbi3lib8x0avj-matrix_cert.pem
tls_private_key_path: /nix/store/2xzj0asq3iqxx194rm0sgbyq8jiqq00r-matrix_key.pem
trusted_key_servers:
- server_name: matrix.org
  verify_keys:
    ed25519:auto: Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw
turn_shared_secret: ''
turn_uris: []
url_preview_enabled: false
url_preview_ip_range_blacklist:
- 127.0.0.0/8
- 10.0.0.0/8
- 172.16.0.0/12
- 192.168.0.0/16
- 100.64.0.0/10
- 169.254.0.0/16
- ::1/128
- fe80::/64
- fc00::/7
url_preview_ip_range_whitelist: []
url_preview_url_blacklist: []
</pre>

psycopg2
<pre>
app_service_config_files: []
database:
  args:
    database: matrix-synapse
    password: synapse
    user: matrix-synapse
  name: psycopg2
dynamic_thumbnails: false
email:
  app_name: Matrix
  notif_from: matrix <matrix@acme.test>
  require_transport_security: true
  smtp_host: acme.test
  smtp_port: 25
enable_metrics: false
enable_registration: false
listeners:
- bind_addresses:
  - 0.0.0.0
  port: 8448
  resources:
  - compress: true
    names:
    - client
  - compress: false
    names:
    - federation
  tls: true
  type: http
  x_forwarded: true
log_config: /var/lib/matrix-synapse/log_config.yaml
max_image_pixels: 32M
max_upload_size: 50M
media_store_path: /var/lib/matrix-synapse/media_store
pid_file: /run/matrix-synapse.pid
presence:
  enabled: false
public_baseurl: https://example.com
registration_shared_secret: unsecure123
report_stats: false
server_name: serverpostgres
signing_key_path: /var/lib/matrix-synapse/homeserver.signing.key
tls_certificate_path: /nix/store/hf0blv27r0b04w9qr3qnbi3lib8x0avj-matrix_cert.pem
tls_private_key_path: /nix/store/2xzj0asq3iqxx194rm0sgbyq8jiqq00r-matrix_key.pem
trusted_key_servers:
- server_name: matrix.org
  verify_keys:
    ed25519:auto: Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw
turn_shared_secret: ''
turn_uris: []
url_preview_enabled: false
url_preview_ip_range_blacklist:
- 127.0.0.0/8
- 10.0.0.0/8
- 172.16.0.0/12
- 192.168.0.0/16
- 100.64.0.0/10
- 169.254.0.0/16
- ::1/128
- fe80::/64
- fc00::/7
url_preview_ip_range_whitelist: []
url_preview_url_blacklist: []
</pre>

### Scope of this PR
What I think is out of scope for this PR is:
- Further changes to option descriptions. If merged I'll gladly create a followup pull request shortly after to tackle this.

Supersedes: #120260
Related: #144575

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [x] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158605
base-commit: 3effa9c7dbe14c8d8d359dbbcf9ff3dc8603fc53
