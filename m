From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/85] vscode-extensions.ms-python.python: 2022.0.1814523869 -> 2022.9.11791004
Date: Fri, 08 Jul 2022 12:40:35 +0000
Message-ID: <179530.c1178944026@nixpkgs.nixlore.dev>
In-Reply-To: <179530@nixpkgs.nixlore.dev>
References: <179530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179530#issuecomment-1178944026
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui: you might want to symlink `pythonFiles/lib/python/debugpy` to nixpkgs `lib/pythonX.X/site-packages/debugpy` and see if it fixes the issue. It might however not work as expected if the extension depends on the specificity of a particular version of debugpy (no sure why it would, but it might).

Manually changing the configuration to point to a nix path is not a sustainable solution as debugger ends up being broken by default for everyone... An alternative might be to see if patching `package.json` `debugAdapterPath` adding a `default` value via `jq`. it might possibly not work as the entry has no default:

```
                            "debugAdapterPath": {
                                "description": "Path (fully qualified) to the python debug adapter executable.",
                                "type": "string"
                            },
```

much better in my opinion making things work without touching `package.json` whenever possible.
