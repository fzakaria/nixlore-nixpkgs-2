From: "thenbe" <thenbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_ollama_0.0.17_=E2=86=92_0.0.19_(added_GPU_suppo?= =?utf-8?q?rt)?=
Date: Mon, 18 Sep 2023 17:18:12 +0000
Message-ID: <255934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255934
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: ollama
- Latest released version: 0.0.19

- Current version on the unstable channel: 0.0.17
- Current version on the stable/release channel:

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@dit7ya

-----

Note for maintainers: Please tag this issue in your PR.

### Extra info

ollama [added](https://github.com/jmorganca/ollama/issues/259) linux gpu support. To enable gpu support, there is a slight [change](https://github.com/jmorganca/ollama/pull/454#issuecomment-1721735024) to the build [process](https://github.com/jmorganca/ollama/blob/c345053a8bf47d5ef8f1fe15d385108059209fba/docs/development.md#building-on-linux-with-gpu-support).

I was able to run successfully by entering the following nix shell, then running `go generate ./... && go build .` (The difference in speed is quite stark!). However, I'm not sure how to translate this to the ollama derivation in nixpkgs. I faced some issues trying to make the `go generate ./...` command work with some of the git submodules.
```nix
devShells = {
  default = pkgs.mkShell {
    packages = with pkgs; [
      cmake
      cudaPackages_12_2.cudatoolkit
      cudaPackages_12_2.cuda_nvcc
    ];
    shellHook = ''
      export CUDA_VERSION=$(${pkgs.cudaPackages_12_2.cuda_nvcc}/bin/nvcc --version | ${pkgs.gnused}/bin/sed -n 's/^.*release \([0-9]\+\)\.\([0-9]\+\).*$/\1/p')
    '';
  };
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255934
