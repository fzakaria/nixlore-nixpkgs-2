From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Thu, 15 Apr 2021 11:40:26 +0000
Message-ID: <119456.c820357116@nixpkgs.nixlore.dev>
In-Reply-To: <119456@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#issuecomment-820357116
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
When shebang is specified, the specified packages always override outer layer of nix-shell. I tried `-I nixpkgs=../../..` but the path is relative to CWD instead of the script, which is annoying.

> which can cause fork bombs on slow machines.

Never. `sleep` is just a guard for someone making a typo in `if` condition. It isn't necessary.

I reverted changes of update script now, but they would not able to work until maintainers update their global `nixpkgs` to have this PR included (normally, until this PR gets into nixos-unstable).

cc @IvarWithoutBones @corngood
