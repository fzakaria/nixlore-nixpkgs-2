From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-cdk: Can not initialize project
Date: Tue, 20 Feb 2024 08:12:33 +0000
Message-ID: <236151.c1953678360@nixpkgs.nixlore.dev>
In-Reply-To: <236151@nixpkgs.nixlore.dev>
References: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151#issuecomment-1953678360
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a very dirty workaround for these issues. I return `devDependencies` array back into `package.json` and cdk gets satisfied it seems.
`flake.nix`:
```nix
{
  description = "AWS CDK";
  inputs.nixpkgs.url = github:nixos/nixpkgs;
  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          self.packages.${system}.default
          (pkgs.python3.withPackages (ps: [ ps.pip ])) # if you use CDK in python
          pkgs.nodejs
        ];
      };
      packages.${system}.default = pkgs.nodePackages.aws-cdk.overrideAttrs (_: {
        preRebuild = ''
          substituteInPlace lib/index.js \
          --replace 'await fs27.copy(fromFile,toFile)' 'await fs27.copy(fromFile, toFile); await fs27.chmod(toFile, 0o644);'
          tar --to-stdout -xf $src package/package.json \
          | ${pkgs.jq}/bin/jq '{"devDependencies"}' > /build/devDependencies.json
        '';
        postInstall = ''
          FIXED_PACKAGE_JSON="$(${pkgs.jq}/bin/jq -s '.[0] * .[1]' package.json /build/devDependencies.json)"
          printf "%s\n" "$FIXED_PACKAGE_JSON" > package.json
        '';
      });
    };
}
```
`flake.lock`:
```json
{"nodes": {"nixpkgs": {"locked": {"lastModified": 1708396807, "narHash": "sha256-PRNwdCEknI5tqpdW7HrDzBd7986BDpwaw13C8NLHi9c=", "owner": "nixos", "repo": "nixpkgs", "rev": "a41cc628170e0c3d42f250c7a8be4d0d41a78c82", "type": "github"}, "original": {"owner": "nixos", "repo": "nixpkgs", "type": "github"}}, "root": {"inputs": {"nixpkgs": "nixpkgs"}}}, "root": "root", "version": 7}
```

I do not understand how to properly patch source code of this TypeScript package. It is already compiled into `index.js` when fetched from NPM. However, `index.js` contents are altered somehow during the `buildNodePackage` and `fs29.copy` becomes `fs27.copy`.
