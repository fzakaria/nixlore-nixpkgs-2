From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode-extensions: properly split marketplace ref attributes
Date: Tue, 19 Jul 2022 12:38:51 +0000
Message-ID: <182090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182090
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that e.g. `postPatch` isn't passed to `mktplcExtRefToFetchArgs.nix`, for example in

```nix
        {
          name = "agda-mode";
          publisher = "banacorn";
          version = "0.3.9";
          sha256 = "0iqp9mldlxbxh4zn3jid07m5cyyhvk0xd5iapqx020yw82s40fmb";
          postPatch = ''
            sed -i '/agda-mode-body {/,/font-size/{/font-size/d}' dist/style.css
          '';
        }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182090
base-commit: 4b90397139936f93c0347848cb7db8a5e3f3d4d4
