From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Mon, 01 May 2023 15:06:34 +0000
Message-ID: <217768.c1529813391@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1529813391
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. I'm not able to reproduce the issue on ccde02e9ff2. Are you?

**flake.nix**:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/ccde02e9ff2";

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          helmfile
          (
            wrapHelm kubernetes-helm {
              plugins = with kubernetes-helmPlugins; [
                helm-diff
                helm-secrets
              ];
            }
          )
        ];
      };
    };
}
```

**helmfile.yaml**:
```yaml
environments:
  default:
    secrets:
      - foo.yaml
```

**foo.yaml**:
```yaml
# This file intentionally left blank.
```


```bash
$ nix develop --command helmfile template
...
  Error: plugin "secrets" exited with error
in ./helmfile.yaml: failed to read helmfile.yaml: failed loading environment secrets with 1 errors
```
