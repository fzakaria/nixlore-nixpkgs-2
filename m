From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] headscale: natively support oidc.client_secret_path
Date: Tue, 21 Feb 2023 10:02:37 +0000
Message-ID: <217482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217482
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Headscale now supports passing the OIDC client secret via a file, as added in [juanfont/headscale#1127][1127]. Lets use that.

The headscale option is `client_secret_path`; let's make it consistent and rename the Nix option to this. Note that I wasn't able to do this:

    mkRenamedOptionModule [ ... "client_secret_file" ] [ ... "client_secret_path" ]

I get such error:

    error: evaluation aborted with the following error message: 'cannot find attribute services.headscale.settings.oidc.client_secret_file''

[1127]: https://github.com/juanfont/headscale/pull/1127


###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested by deploying on a real server with `oidc.client_secret_path` set.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217482
base-commit: 16c5fd766d22a2689e2fb97e471902904407a2f4
