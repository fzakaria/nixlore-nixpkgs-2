From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Sun, 16 May 2021 23:00:31 +0000
Message-ID: <92814.c841890028@nixpkgs.nixlore.dev>
In-Reply-To: <92814@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#issuecomment-841890028
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher I'm glad you've found an even better approach. When porting those expressions to Nixpkgs, keep in mind that Hydra won't let you import from derivation (e.g. `import "${nix-dart}/something.nix"`, but same for `builtins.readFile` etc).
If the derivation is static, you can copy the necessary files into nixpkgs and import those instead. If changes are necessary, hopefully upstream can be refactored to make maintenance easier.
If the derivation is a function of "user input" such as the package source they're trying to build, we'll need to work around that for packages that are packaged in Nixpkgs itself. For packages outside Nixpkgs, using a function that uses import from derivation is acceptable.
