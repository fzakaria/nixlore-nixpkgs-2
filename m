From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: restore and build testProjectFile
Date: Wed, 22 Dec 2021 12:37:55 +0000
Message-ID: <151468.c999546423@nixpkgs.nixlore.dev>
In-Reply-To: <151468@nixpkgs.nixlore.dev>
References: <151468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151468#issuecomment-999546423
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please fix build failure of jackett on x86_64-darwin: https://github.com/NixOS/nixpkgs/pull/151468/checks?check_run_id=4588836733 (`ln: failed to create symbolic link '/nix/store/ibqqs49yif3jjzs67smciba8fjqmwrwy-jackett-0.20.184/bin/Jackett': File exists`)

Huh, i didn't know executable name differentiates on linux and darwin. It should now always contain both the legacy and regular executable name on both platforms. Waiting on ofborg to build it, as I don't have a darwin machine.

> Maybe we can just set doCheck = !(stdenv.isDarwin && stdenv.isAarch64); # mono is not available on aarch64-darwin ?

Done :+1:
