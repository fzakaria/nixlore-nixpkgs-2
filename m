From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-sam-cli 1.37.0 fails to build
Date: Fri, 06 May 2022 19:25:56 +0000
Message-ID: <171850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171850
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
building the system configuration...
error: builder for '/nix/store/l9v8pv7hs5mzg8xqxizbmk23hrl5v2gx-aws-sam-cli-1.37.0.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: chevron~=0.12 in /nix/store/7gspcy20jy05lwki8gfasksmm4x57h29-python3.9-chevron-0.13.1/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (0.13.1)
       > Requirement already satisfied: Flask~=2.0 in /nix/store/ar9m96si78y2379h62dzsk1hqcc5s6mb-python3.9-Flask-2.1.1/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (2.1.1)
       > Requirement already satisfied: aws-lambda-builders in /nix/store/c5qrdqc4ikby56b35hhb8q42dw37g0qy-python3.9-aws-lambda-builders-1.15.0/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (1.15.0)
       > Requirement already satisfied: boto3==1.*,>=1.18.32 in /nix/store/hc3662r2mvag9fqbai767wmv5mjlfpns-python3.9-boto3-1.21.30/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (1.21.30)
       > Requirement already satisfied: dateparser>=0.7 in /nix/store/60k7ilmqfaln34gvfkgnr9lyz38lw0z3-python3.9-dateparser-1.1.1/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (1.1.1)
       > Requirement already satisfied: PyYAML in /nix/store/8wj4rbkmfalrm5v8vd65mwshiym4v1q4-python3.9-pyyaml-6.0/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (6.0)
       > Requirement already satisfied: requests in /nix/store/f37pz6lnr3gbmra5s5q3yphm2yw487hm-python3.9-requests-2.27.1/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (2.27.1)
       > ERROR: Could not find a version that satisfies the requirement jmespath~=0.10.0 (from aws-sam-cli) (from versions: none)
       > ERROR: No matching distribution found for jmespath~=0.10.0
       >
       For full logs, run 'nix log /nix/store/l9v8pv7hs5mzg8xqxizbmk23hrl5v2gx-aws-sam-cli-1.37.0.drv'.
error: 1 dependencies of derivation '/nix/store/qxxdhmql4a67kk6sx131smfman65sdgv-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3dsjdy6zqvmlnyjb962qvm7av7xiw5wq-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/amrxijq3dhipp6havkaaycr2df8rm98p-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dhqqcnabazxkhv74v8bc8qyr0r3v8drw-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2znavaaxn2pfwlkp7gygladgdg0ysdqc-activation-pablo.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ib455cllwzblmsaqjdykjlkrr0l51s7z-darwin-system-22.05.20220506.d59dd43+darwin4.bb3baef.drv' failed to build
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.aws-sam-cli`

### Expected behavior
It should install normally.

### Additional context
Nixpkgs commit d59dd43e49f24b58fe8d5ded38cbdf00c3da4dc2

### Notify maintainers

@lo1tuma

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.7.0`
 - channels(pablo): `"darwin, home-manager, nixpkgs"`
 - channels(root): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171850
