From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 19:38:03 +0000
Message-ID: <99968.c721335250@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-721335250
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I prefer to avoid using `buildFHSUserEnv`, because its more of a last-resort method, but I understand why some would like it. For that reason I would prefer to be able to choose.

Being able to use vscode extensions with no additional effort is a pretty big win for some (myself included, where some projects just say to inherit the vscode settings to avoid linting and styling CI pain)

I'll refactor the package so there's a `fhs` attr on the `passthru`. And  people can just do `programs.vscode.package = pkgs.vscode.fhs;` in home-manager to bring it in
