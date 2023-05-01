From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-language-server packaging issues
Date: Mon, 01 May 2023 18:40:44 +0000
Message-ID: <229337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229337
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised we have multiple pylsp plugins packaged up, but I don't see a clear way to actually use them in a clean way.

They all depend on `python-lsp-server`, which makes propagating them into a `python-lsp-server` environment an infinite recursion.

Paired with the necessary overrides to make use of optional dependencies, this makes for a horrible usability, that warrants some explanation and documentation - ideally by its maintainers.

How are all of you using and especially combining those packages?

- python-lsp-black, pylsp-mypy @cpcloud 
- python-lsp-jsonrpc, python-lsp-server @fabaff 
- python-jsp-ruff @linsui 

Crimes were committed while trying to come up with a way to use these together. What follows isn't a reasonable solution an enduser can come up with.

```nix
let
  python = pkgs.python3.override {
    packageOverrides = self: super: {
      python-lsp-server = super.python-lsp-server.overridePythonAttrs (oldAttrs: {
        propagatedBuildInputs = oldAttrs.propagatedBuildInputs or [] ++ [
          self.python-lsp-black
          self.python-lsp-ruff
        ]
        # completions & renaming
        ++ oldAttrs.passthru.optional-dependencies.rope
        # complexity
        ++ oldAttrs.passthru.optional-dependencies.mccabe;
      });

      python-lsp-black = super.python-lsp-black.overridePythonAttrs (oldAttrs: {
        postPatch = oldAttrs.postPatch or '''' + ''
          substituteInPlace setup.cfg \
            --replace "python-lsp-server>=1.4.0;" ""
        '';

        propagatedBuildInputs = with super; [
          black
          toml        
        ];
  
        doCheck = false;
      });

      python-lsp-ruff = super.python-lsp-ruff.overridePythonAttrs (oldAttrs: {
        postPatch = oldAttrs.postPatch or '''' + ''
          sed -i '/python-lsp-server/d' pyproject.toml
        '';
      
        nativeBuildInputs = with super; [
          setuptools          
        ];

        propagatedBuildInputs = with super; [
          lsprotocol
          tomli
        ];
  
        doCheck = false;
      });
    };
  };
in
  environment.systemPackages = [ python.pkgs.python-lsp-server ];

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229337
