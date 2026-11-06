From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mesh-llmPlugins.openai-endpoint, mesh-llmPlugins.capsules: init; nixos/mesh-llm: add plugins option
Date: Fri, 06 Nov 2026 23:19:57 +0000
Message-ID: <583565.c6698304165@nixpkgs.nixlore.dev>
In-Reply-To: <583565@nixpkgs.nixlore.dev>
References: <583565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583565#issuecomment-6698304165
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106231957.LVhGTkWOtZq9IQETiGcY5R-48C6HxBcqJYjbrPh5DKA@z>

Updated after a review:
- `plugin` entries in `settings` with the same name are now merged into the packaged plugin's entry, so settings like `url` no longer drop the others. The VM test sets one and checks the host loads the plugin.
- Plugins use `cargoHash`; the vendored lockfiles are gone.
- nixpkgs' `protoc` instead of the prebuilt one. openai-endpoint and capsules pin a mesh-llm-plugin from before it honoured `PROTOC`, so a small patch of the vendored build script does that until they bump it.
- capsules ships no web UI: the host serves a plugin's web UI only for plugins installed with `mesh-llm plugins install`.
- Apache-2.0 as upstream declares, `tag = "v${finalAttrs.version}"`, darwin for all.

*Prepared with Claude Code (claude-opus-5-5).*
