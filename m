From: "billewanick" <billewanick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Lemmy module with database
Date: Sat, 02 Oct 2021 19:19:37 +0000
Message-ID: <139174.c932807408@nixpkgs.nixlore.dev>
In-Reply-To: <139174@nixpkgs.nixlore.dev>
References: <139174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139174#issuecomment-932807408
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I tried adding in a `postInstall` to copy the [assets folder](https://github.com/LemmyNet/lemmy-ui/tree/main/src/assets), but it doesn't build, probably because it's a Import from Derivation. The output I get is:
```
❯ nix-build . -A lemmy-ui
these 2 derivations will be built:
  /nix/store/sfjnrvi884ad8wbh5f8b0smv3w3l1baw-lemmy-ui.drv
  /nix/store/qc9iv3l9ajx5vypkjrfjzkyarmi3v64c-lemmy-ui.drv
error: 1 dependencies of derivation '/nix/store/qc9iv3l9ajx5vypkjrfjzkyarmi3v64c-lemmy-ui.drv' failed to build
```

But without the `src` it doesn't find the assets or build otherwise.
