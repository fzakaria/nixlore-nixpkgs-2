From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix android prebuilt toolchains
Date: Sun, 26 Jun 2022 06:09:18 +0000
Message-ID: <160554.c1166425839@nixpkgs.nixlore.dev>
In-Reply-To: <160554@nixpkgs.nixlore.dev>
References: <160554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160554#issuecomment-1166425839
X-GitHub-Login: Cloudef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR, updated the repo.json, and also fixed issue where -pie linker flag is needed for executables. So I used a slight hack to achieve this:
https://github.com/NixOS/nixpkgs/blob/498d7618d8c25e9bc9d71c8a0b45cd6fbd06d51b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix#L134

The canExecute change probably could check that libcs are same instead of isAndroid.
