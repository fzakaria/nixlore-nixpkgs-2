From: "GuillaumeRochat" <GuillaumeRochat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postcss-cli fails to start, unable to find postcss package
Date: Fri, 25 Feb 2022 23:05:02 +0000
Message-ID: <145618.c1051343233@nixpkgs.nixlore.dev>
In-Reply-To: <145618@nixpkgs.nixlore.dev>
References: <145618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145618#issuecomment-1051343233
X-GitHub-Login: GuillaumeRochat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this actually be because `postcss-cli` (the bin) lists `postcss` (the lib) as a peerDependency since version 8 https://github.com/postcss/postcss-cli/blob/8.0.0/package.json#L46

Whenever node2nix runs, it doesn't check for peer dependencies so `postcss` (the lib) is not included. According to the node-packages.nix on master, the postcss-cli does not have postcss in its dependencies.
