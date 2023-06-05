From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-cdk: Can not initialize project
Date: Mon, 05 Jun 2023 21:06:56 +0000
Message-ID: <236151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236151
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When initializing a project with `aws-cdk`, I get the following error:
```
nix run nixpkgs#nodePackages.aws-cdk -- init app --language typescript
Applying project template app for typescript

Cannot read properties of undefined (reading 'replace')
```

### Expected behavior
The project is correctly initialized.

### Additional context
I can initialize the project using `pkgs.nodejs` and `npx aws-cdk init app --language typescript`, which is a bit weird.

### Notify maintainers
No maintainers are listed.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.11 (Tapir), 23.11.20230605.7409480`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.0`
 - nixpkgs: `/nix/store/my1b33f1dm7srg8ngcmk769ahkslgkaz-source`
```

Thanks!

EDIT: When running the failing command with `--verbose`, I get the following stack trace:
```
[22:56:19] Determining if we're on an EC2 instance.
[22:56:19] Does not look like an EC2 instance.
[22:56:19] Reading cached notices from /home/dominik/.cdk/cache/notices.json
[22:56:19] Unable to determine AWS region from environment or AWS configuration (profile: "default"), defaulting to 'us-east-1'
[22:56:19] Toolkit stack: CDKToolkit
Applying project template app for typescript
[22:56:19] Reading cached notices from /home/dominik/.cdk/cache/notices.json

Cannot read properties of undefined (reading 'replace')
[22:56:20] TypeError: Cannot read properties of undefined (reading 'replace')
    at InitTemplate.expand (/nix/store/npl84qpcnya069k8389rd81l7jjsll53-aws-cdk-2.82.0/lib/node_modules/aws-cdk/lib/index.js:402:27303)
    at InitTemplate.installFiles (/nix/store/npl84qpcnya069k8389rd81l7jjsll53-aws-cdk-2.82.0/lib/node_modules/aws-cdk/lib/index.js:402:26436)
    at async InitTemplate.install (/nix/store/npl84qpcnya069k8389rd81l7jjsll53-aws-cdk-2.82.0/lib/node_modules/aws-cdk/lib/index.js:402:25683)
    at async initializeProject (/nix/store/npl84qpcnya069k8389rd81l7jjsll53-aws-cdk-2.82.0/lib/node_modules/aws-cdk/lib/index.js:402:21259)
    at async cliInit (/nix/store/npl84qpcnya069k8389rd81l7jjsll53-aws-cdk-2.82.0/lib/node_modules/aws-cdk/lib/index.js:402:19478)
    at async exec4 (/nix/store/npl84qpcnya069k8389rd81l7jjsll53-aws-cdk-2.82.0/lib/node_modules/aws-cdk/lib/index.js:455:51970)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236151
