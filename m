From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feat(npm): buildNpmPackage to aling with NPM specification and implementations for copying files
Date: Wed, 24 May 2023 10:42:09 +0000
Message-ID: <219673.c1560884638@nixpkgs.nixlore.dev>
In-Reply-To: <219673@nixpkgs.nixlore.dev>
References: <219673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219673#issuecomment-1560884638
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I just tested this and the only reason it does not work, is because the `dist` files are not specified as files to install in package.json: https://docs.npmjs.com/cli/v9/configuring-npm/package-json?v=true#files

However, we do need to be installing the file specified by the `main` field accoridng to that doc, so I'll make a PR that fixes that

This is not an issue that has anything to do with workspaces
