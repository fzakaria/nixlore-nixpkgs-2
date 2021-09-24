From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zola doesn't build on my M1 Darwin
Date: Fri, 24 Sep 2021 20:32:23 +0000
Message-ID: <139208.c926902985@nixpkgs.nixlore.dev>
In-Reply-To: <139208@nixpkgs.nixlore.dev>
References: <139208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139208#issuecomment-926902985
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you (or anyone with access to aarch64-darwin) try another run against my branch?

```
{
  description = "issue-139208";

  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.nixpkgs.url = "github:0x4A6F/nixpkgs/master-139208";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in
      rec {
        devShell = pkgs.mkShell
          {
            buildInputs = with pkgs; [
              zola
            ];
          };
      }
    );
}
```
