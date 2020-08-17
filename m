From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.9.12 -> 2.10.0; ansible_2_7: drop
Date: Mon, 17 Aug 2020 16:34:33 +0000
Message-ID: <95683.r468620412@nixpkgs.nixlore.dev>
In-Reply-To: <95683@nixpkgs.nixlore.dev>
References: <95683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95683#pullrequestreview-468620412
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actions LGTM

However, it appears that `ansible_2_10` no longer installs the "ansible" module, and instead just installs "ansible_base". Not sure if this is an upstream bug, but it breaks all of the other ansible packages

```
https://github.com/NixOS/nixpkgs/pull/95683
7 packages failed to build:
ansible-lint python27Packages.pytest-ansible python37Packages.ansible-kernel python37Packages.ansible-lint python37Packages.pytest-ansible python38Packages.ansible-kernel python38Packages.pytest-ansible

7 packages built:
ansible ansible_2_9 kargo python27Packages.ansible python37Packages.ansible python37Packages.ansible-runner python38Packages.ansible-runner
```

ansible 2.10 site-packages:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-95683]$ ls ./results/ansible/lib/python3.8/site-packages/ansible
ansible/                       ansible_base-2.10.0.dist-info/ ansible_test/
```
