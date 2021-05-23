From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add `writeScript` function to shell package passthru
Date: Sun, 23 May 2021 12:02:39 +0000
Message-ID: <124080.c846552006@nixpkgs.nixlore.dev>
In-Reply-To: <124080@nixpkgs.nixlore.dev>
References: <124080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124080#issuecomment-846552006
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An unfortunate thing, though, is that the generated derivation seems to depend on a bootstrap stdenv:

```
❯ nix show-derivation /nix/store/ycqghxv3d5g964r90l26rgqxdzxj74dk-test.drv
{
  "/nix/store/ycqghxv3d5g964r90l26rgqxdzxj74dk-test.drv": {
    "outputs": {
      "out": {
        "path": "/nix/store/qgvsw1nhzkcqb5scbs43zbhr5dda9qls-test"
      }
    },
    "inputSrcs": [
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
    ],
    "inputDrvs": {
      "/nix/store/0zhkga32apid60mm7nh92z2970im5837-bootstrap-tools.drv": [
        "out"
      ],
      "/nix/store/13fd9hhm4m73yn3sxxn8y0fqi6jxczfg-bootstrap-stage4-stdenv-linux.drv": [
        "out"
      ],
      "/nix/store/vcaf2z470ws43gqjhyi986xmrzlclk23-bash-4.4-p23.drv": [
        "out"
      ]
    },
    "platform": "x86_64-linux",
    "builder": "/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash",
    "args": [
      "-e",
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh"
    ],
    "env": {
      "allowSubstitutes": "",
      "buildCommand": "n=$out\nmkdir -p \"$(dirname \"$n\")\"\n\nif [ -e \"$textPath\" ]; then\n  mv \"$textPath\" \"$n\"\nelse\n  echo -n \"$text\" > \"$n\"\nfi\n\n/nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/bash -n $out\n\n\n(test -n \"$executable\" && chmod +x \"$n\") || true\n",
      "buildInputs": "",
      "builder": "/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "executable": "1",
      "name": "test",
      "nativeBuildInputs": "",
      "out": "/nix/store/qgvsw1nhzkcqb5scbs43zbhr5dda9qls-test",
      "outputs": "out",
      "passAsFile": "buildCommand text",
      "patches": "",
      "preferLocalBuild": "1",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "stdenv": "/nix/store/afnpwaq7adkwkbl09qgyady117ddnady-bootstrap-stage4-stdenv-linux",
      "strictDeps": "",
      "system": "x86_64-linux",
      "text": "#!/nix/store/a4yw1svqqk4d8lhwinn9xp847zz9gfma-bash-4.4-p23/bin/bash\necho Hello, world!"
    }
  }
}
```

Since we're using the final Bash package I'm a bit confused why this is. I think if this cannot be fixed then the idea is pretty dead in the water.
