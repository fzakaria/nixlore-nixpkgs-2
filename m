From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iosevka-comfy no longer builds after upgrade to 0.3.1
Date: Mon, 08 Aug 2022 07:35:26 +0000
Message-ID: <185633.c1207772286@nixpkgs.nixlore.dev>
In-Reply-To: <185633@nixpkgs.nixlore.dev>
References: <185633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185633#issuecomment-1207772286
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am aware of the issue, but it was not caused by my PR, because it is building with the merge commit of the PR:

```sh
$ nix-build https://github.com/NixOS/nixpkgs/archive/0d440c18119406feb8a32cd5ec2ff0b83fc9104b.tar.gz -A iosevka-comfy.comfy
/nix/store/zilmqq5132fv26lib5c26gljc12q1n6q-iosevka-comfy-0.3.1
```

The problem was introduced with commit https://github.com/NixOS/nixpkgs/pull/185101/commits/d763334cb3744e02db3dfe92af8a802b7de6bf27 from PR https://github.com/NixOS/nixpkgs/pull/185101 , which is an unrelated node-packages update. If I revert that commit, it builds again.

You can also see this in Hydra https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.iosevka-comfy.comfy.x86_64-linux as there is on working build with version "0.3.1" and then it broke.
