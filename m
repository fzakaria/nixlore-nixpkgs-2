From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] envoy: 1.25.1 -> 1.26.1
Date: Fri, 12 May 2023 08:09:42 +0000
Message-ID: <231429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231429
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/envoyproxy/envoy/compare/v1.25.1...v1.26.1

* v1.25.2 (https://www.envoyproxy.io/docs/envoy/v1.26.1/version_history/v1.25/v1.25.2)
  * dependency: update Kafka to resolve CVE-2023-25194.
  * docker: unify published images as tag variants. For example, envoyproxy/envoy-dev is now available as envoyproxy/envoy:dev
  * ext_authz: deprecated (1.25.0) [ext_authz.v3.AuthorizationRequest.allowed_headers](https://www.envoyproxy.io/docs/envoy/v1.25.6/api-v3/extensions/filters/http/ext_authz/v3/ext_authz.proto#envoy-v3-api-field-extensions-filters-http-ext-authz-v3-authorizationrequest-allowed-headers) in favour of [ext_authz.v3.ExtAuthz.allowed_headers](https://www.envoyproxy.io/docs/envoy/v1.25.6/api-v3/extensions/filters/http/ext_authz/v3/ext_authz.proto#envoy-v3-api-field-extensions-filters-http-ext-authz-v3-extauthz-allowed-headers).
* v1.25.3 (https://www.envoyproxy.io/docs/envoy/v1.26.1/version_history/v1.25/v1.25.3)
  * dependency: update Wasmtime -> 6.0.1, to resolve CVE-2023-26489, CVE-2023-27477.
* v1.25.4 (https://www.envoyproxy.io/docs/envoy/v1.26.1/version_history/v1.25/v1.25.4)
  * http: Validate upstream request header names and values. The new runtime flag envoy.reloadable_features.validate_upstream_headers can be used for revert this behavior.
  * grpc: when Envoy was configured to use ext_authz, ext_proc, tap, ratelimit filters, and grpc access log service and an http header with non-UTF-8 data was received, Envoy would generate an invalid protobuf message and send it to the configured service. The receiving service would typically generate an error when decoding the protobuf message. For ext_authz that was configured with failure_mode_allow: true, the request would have been allowed in this case. For the other services, this could have resulted in other unforseen errors such as a lack of visibility into requests (eg request not logged). Envoy will now by default sanitize the values sent in gRPC service calls to be valid UTF-8, replacing data that is not valid UTF-8 with a ‘!’ character. This behavioral change can be temporarily reverted by setting runtime guard envoy.reloadable_features.service_sanitize_non_utf8_strings to false.
  * http: fixed a bug where x-envoy-original-path was not being sanitized when sent from untrusted users. This behavioral change can be temporarily reverted by setting envoy.reloadable_features.sanitize_original_path to false.
  * http: stop forwarding :method value which is not a valid token defined in https://www.rfc-editor.org/rfc/rfc9110#section-5.6.2. Also, reject :method and :scheme headers with multiple values.
  * http3: reject pseudo headers violating RFC 9114. Specifically, pseudo-header fields with more than one value for the :method (non-CONNECT), :scheme, and :path; or pseudo-header fields after regular header fields; or undefined pseudo-headers.
  * lua: lua coroutine should not execute after local reply is sent.
  * oauth2: fixed a bug where the oauth2 filter would crash if it received a redirect URL without a state query param set.
* v1.25.5 (https://www.envoyproxy.io/docs/envoy/v1.26.1/version_history/v1.25/v1.25.5)
  * dependency: update Curl -> 8.0.1 to resolve CVE-2023-27535, CVE-2023-27536, CVE-2023-27538.
  * http: amend the fix for x-envoy-original-path so it removes the header only at edge. Previously this would also remove the header at any Envoy instance upstream of an external request, including an Envoy instance that added the header.
* v1.25.6 (https://www.envoyproxy.io/docs/envoy/v1.26.1/version_history/v1.25/v1.25.6)
  * tls: Fix build FIPS compliance when using both FIPS mode and Wasm extensions (--define boringssl=fips and --define wasm=v8).
* v1.26.0 (https://www.envoyproxy.io/docs/envoy/v1.26.1/version_history/v1.26/v1.26.0)
  * many
* v1.26.1 (https://www.envoyproxy.io/docs/envoy/v1.26.1/version_history/v1.26/v1.26.1)
  * tls: Fix build FIPS compliance when using both FIPS mode and Wasm extensions (--define boringssl=fips and --define wasm=v8).

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/231429
base-commit: 0a737c52e6be6d59cdf8701946d2a5cbd1da0f07
