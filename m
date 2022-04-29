From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aws-lambda-builders: 1.14.0 -> 1.15.0
Date: Fri, 29 Apr 2022 12:52:13 +0000
Message-ID: <170578.c1113276673@nixpkgs.nixlore.dev>
In-Reply-To: <170578@nixpkgs.nixlore.dev>
References: <170578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170578#issuecomment-1113276673
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

excerpt of nixpkgs-review output
```
error: builder for '/nix/store/k6z6qvrs62vxszmrkmpac4pn99r4jr69-aws-sam-cli-1.37.0.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: cookiecutter~=1.7.2 in /nix/store/6cx05pzj11141j6v23x0vklfddh7rdsw-python3.9-cookiecutter-1.7.3/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (1.7.3)
       > Requirement already satisfied: aws-lambda-builders in /nix/store/bghm3v22nhh5aai86k9xm628das6c1ff-python3.9-aws-lambda-builders-1.15.0/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (1.15.0)
       > Requirement already satisfied: PyYAML in /nix/store/pvxvi6h41h61wd7szzi98zql26mb578h-python3.9-pyyaml-6.0/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (6.0)
       > Requirement already satisfied: typing-extensions in /nix/store/xx11r9x0lvif6lw8imykbhjr83klnggl-python3.9-typing-extensions-4.1.1/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (4.1.1)
       > Requirement already satisfied: tomlkit in /nix/store/abxf2mc146gsj6l084003f7j0b45g008-python3.9-tomlkit-0.10.1/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (0.10.1)
       > Requirement already satisfied: serverlessrepo==0.1.10 in /nix/store/302blsrdbqnnkm0gad7jqdmq27kpw7kk-python3.9-serverlessrepo-0.1.10/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (0.1.10)
       > Requirement already satisfied: Flask~=2.0 in /nix/store/q07dwn6b7rl574ka43xq5f8d7j17apzd-python3.9-Flask-2.1.1/lib/python3.9/site-packages (from aws-sam-cli==1.37.0) (2.1.1)
       > ERROR: Could not find a version that satisfies the requirement jmespath~=0.10.0 (from aws-sam-cli) (from versions: none)
       > ERROR: No matching distribution found for jmespath~=0.10.0
       > 
       For full logs, run 'nix log /nix/store/k6z6qvrs62vxszmrkmpac4pn99r4jr69-aws-sam-cli-1.37.0.drv'.
error: 1 dependencies of derivation '/nix/store/ssp5zjpsi54k0gpv0x4w2bd5p1zdi2kk-review-shell.drv' failed to build
```
aws-sam-cli is failed due to jsmepath, so this PR is not the breakage.

Change looks good to me.
