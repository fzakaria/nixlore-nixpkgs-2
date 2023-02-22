From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-language-nodejs: init at 3.47.0
Date: Wed, 22 Feb 2023 12:14:17 +0000
Message-ID: <202462.c1439921395@nixpkgs.nixlore.dev>
In-Reply-To: <202462@nixpkgs.nixlore.dev>
References: <202462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202462#issuecomment-1439921395
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to use the typescript SDK but still couldn't do it: 


```
$ pulumi ... up
...
Diagnostics:
  pulumi:pulumi:Stack (ci-runners-dev):
    error: It looks like the Pulumi SDK has not been installed. Have you run npm install or yarn install?

$ pulumi plugin ls
NAME     KIND      VERSION  SIZE    INSTALLED      LAST USED
aws      resource  4.38.0   350 MB  11 months ago  4 months ago
aws      resource  4.36.0   360 MB  1 year ago     4 months ago
aws      resource  4.17.0   277 MB  2 months ago   2 months ago
command  resource  0.0.3    24 MB   11 months ago  4 months ago
vault    resource  4.5.0    44 MB   2 months ago   2 months ago
```
My nix shell contains:
```
                pkgs.pulumi-bin # pulumi helps provisioning EC2 machines
                pkgs.nodejs # needed for pulumi
                pulumiPackages.pulumi-language-nodejs
```
