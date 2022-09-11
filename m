From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Sun, 11 Sep 2022 12:21:08 +0000
Message-ID: <189539.c1242952971@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1242952971
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka Firstly, Node 14 does not support using Git dependencies from a cache, see https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1238844236 -- that's why it's trying to run Git. This should probably be made clear somehow so this isn't confusing people.

Secondly, the error you're receiving on Node 18 is actually covering up another error. Can you provide full logs? There should be an error right above it, which is the actual error you're running into. This should also probably be made clearer, to avoid confusion.

Without looking at the full logs, I'm guessing this is failing on Node 18 because the lockfile you're using is for a version 1 lockfile. Can you try updating it to version 2 (run `npm install` with a recent version of npm) and try again?
