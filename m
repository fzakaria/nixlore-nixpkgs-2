From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/matrix-synapse: use `registration_shared_secret_path`
Date: Thu, 24 Nov 2022 15:34:16 +0000
Message-ID: <202694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202694
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As `services.matrix-synapse.settings.registration_shared_secret` says...
>https://github.com/NixOS/nixpkgs/blob/f10cdcf31dd2a436edbf7f0ad82c44b911804bc8/nixos/modules/services/matrix/matrix-synapse.nix#L237

In order to avoid putting secrets in the public nix store https://github.com/NixOS/nix/issues/8

https://github.com/matrix-org/synapse/pull/13614 adds support for `registration_shared_secret_path`, which allows us to point to a path with the shared secret. This would be a cleaner solution.

### Notify maintainers

From `teams.matrix.members`:
@ma27
@fadenb
@mguentner
@ekleog
@ralith
@dandellion
@sumnerevans

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202694
