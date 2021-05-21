From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Fri, 21 May 2021 05:14:25 +0000
Message-ID: <123720.r665094414@nixpkgs.nixlore.dev>
In-Reply-To: <123720@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#pullrequestreview-665094414
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks remote building again. In the remote build case `nixFlakeBuild` will output the remote store path, but that isn't used. Instead, it will try to read the store path from a `result` or `${tmpDir}/result` symlink, but that symlink isn't available.
