From: "13k" <13k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-language-server packaging issues
Date: Fri, 05 Jan 2024 00:31:02 +0000
Message-ID: <229337.c1877951362@nixpkgs.nixlore.dev>
In-Reply-To: <229337@nixpkgs.nixlore.dev>
References: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337#issuecomment-1877951362
X-GitHub-Login: 13k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just mentioning this if anyone is interested in a workaround for a standalone package.

Following nixvim's approach, I also got it working with home-manager (flake setup) and a custom package:

```nix
# ./packages/python-lsp-server/default.nix
{
  pylsp-mypy,
  pylsp-rope,
  python-lsp-server,
}:
with builtins; let
  removeInput = inputs: filter (pkg: pkg.pname != "python-lsp-server") (inputs or []);

  patchSetupCfg = postPatch:
    (postPatch or "")
    + ''
      sed -i '/python-lsp-server/d' setup.cfg
    '';

  pylsp-mypy' = pylsp-mypy.overridePythonAttrs (oldAttrs: {
    doCheck = false;
    propagatedBuildInputs = removeInput oldAttrs.propagatedBuildInputs;
    postPatch = patchSetupCfg oldAttrs.postPatch;
  });

  pylsp-rope' = pylsp-rope.overridePythonAttrs (oldAttrs: {
    doCheck = false;
    propagatedBuildInputs = removeInput oldAttrs.propagatedBuildInputs;
    postPatch = patchSetupCfg oldAttrs.postPatch;
  });

  thirdPartyPlugins = [pylsp-mypy' pylsp-rope'];
in
  python-lsp-server.overridePythonAttrs (oldAttrs: {
    propagatedBuildInputs =
      (oldAttrs.propagatedBuildInputs or [])
      ++ python-lsp-server.optional-dependencies.rope
      ++ thirdPartyPlugins;

    disabledTests =
      (oldAttrs.disabledTests or [])
      ++ [
        "test_notebook_document__did_open"
        "test_notebook_document__did_change"
      ];
  })
```

```nix
# flake.nix
{
  # ...
  modules = [./home.nix];
  # ...
}

# home.nix
{
  # ...
  home = {
    # ...
    packages = [
      (pkgs.python3Packages.callPackage ./packages/python-lsp-server {})
      # ...
    ];
    # ...
  },
  # ...
}
```
