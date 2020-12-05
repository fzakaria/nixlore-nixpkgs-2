From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install from live cd media
Date: Sat, 05 Dec 2020 18:45:00 +0000
Message-ID: <105838.c739333346@nixpkgs.nixlore.dev>
In-Reply-To: <105838@nixpkgs.nixlore.dev>
References: <105838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105838#issuecomment-739333346
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely what's happening is there's a few packages being added to your configuration unintentionally. And thus nix will try to fetch them.

There's also the `isoImage.includeSystemBuildDependencies` option if you want to make your own iso, it will dramatically inflate the size of the iso as you're downloading all of the build dependencies as well.
