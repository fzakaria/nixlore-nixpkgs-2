From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.aws-sam-cli not longer installs via nixpkgs unstable
Date: Fri, 26 Jun 2020 21:35:37 +0000
Message-ID: <91132.c650413879@nixpkgs.nixlore.dev>
In-Reply-To: <91132@nixpkgs.nixlore.dev>
References: <91132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91132#issuecomment-650413879
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried again today to install. It looks like the boto3 package has been fixed, so the installation process progresses further.

However, `aws-sam-cli` is still failing to install with the following package not being resolved properly:
`ERROR: Could not find a version that satisfies the requirement jmespath~=0.9.5 (from aws-sam-cli==0.44.0)`

Here's the output of where it starts to fail:

```
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/aws-sam-cli-0.44.0/dist /build/aws-sam-cli-0.44.0
Processing ./aws_sam_cli-0.44.0-py3-none-any.whl
Requirement already satisfied: serverlessrepo~=0.1.9 in /nix/store/621xw1zbcmzjpb4g5xb22zp6wb4ww714-python3.8-serverlessrepo-0.1.10/lib/python3.8/site-packages (from aws-sam-cli==0.44.0) (0.1.10)
Requirement already satisfied: Flask~=1.0.2 in /nix/store/rb2kmbdh5lfzwva8jsad2i3wfx9lkzsq-python3.8-Flask-1.0.2/lib/python3.8/site-packages (from aws-sam-cli==0.44.0) (1.0.2)
Requirement already satisfied: cookiecutter~=1.6.0 in /nix/store/531xsvm678xmza85dpsypq4fflfaadk5-python3.8-cookiecutter-1.6.0/lib/python3.8/site-packages (from aws-sam-cli==0.44.0) (1.6.0)
Requirement already satisfied: python-dateutil~=2.6 in /nix/store/qc4d6cyggd4fdhd3i0swl46sxr0dc90z-python3.8-python-dateutil-2.8.1/lib/python3.8/site-packages (from aws-sam-cli==0.44.0) (2.8.1)
ERROR: Could not find a version that satisfies the requirement jmespath~=0.9.5 (from aws-sam-cli==0.44.0) (from versions: none)
ERROR: No matching distribution found for jmespath~=0.9.5 (from aws-sam-cli==0.44.0)
builder for '/nix/store/93rdl7adsc518rq76fcnzz09gbbvyvfc-aws-sam-cli-0.44.0.drv' failed with exit code 1
cannot build derivation '/nix/store/9b4j70xzwcvwv7jjf5cf5dzw4z354w1k-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dm4llbqcgyr94sr0nf7pcsyb9n6093f2-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dm4llbqcgyr94sr0nf7pcsyb9n6093f2-home-manager-generation.drv' failed
make: *** [Makefile:36: switch] Error 1
```
