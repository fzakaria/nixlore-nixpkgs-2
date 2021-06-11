From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Fri, 11 Jun 2021 09:20:06 +0000
Message-ID: <121583.c859427850@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-859427850
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on the graduation requirements these two moths, so there would be little or no progress on this PR.

I plan to construct registries as attribute sets
```Nix
openvsx = {
  registry-reference-attrs = {
    # ...
    bbenoist.Nix = {
      publisher = "bbenoist";
      name = "Nix";
      version = "1.0.1";
      sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # It will be the real hash of course.
    };
  };
  meta-attrs = {
    descriptions = "blablabla";
    homepage = "blablabla";
  };
}
```
and to add `openvsx.extensions` programmatically.

Some meta attributes can be extracted from `package.json` inside the VSIX file.

An issue would be long attribute chains:

In order to keep backward compatibility, extensions from vscode marketplace need to be injected under `vscode-extensions`. If the registries are also put under the `vscode-extension` attribute, there would be something like `pkgs.vscode-extensions.registries.vscode-marketplace.extensions`, which seems to be too long.

Would it be better to have `pkgs.vscode-registries` instead?

BTW, is it more preferable to use `registryRef` or `registry-reference`? `registryRefAttrs` or `registry-reference-attrs`?
