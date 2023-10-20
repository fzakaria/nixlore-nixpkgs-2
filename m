From: "thomashoneyman" <thomashoneyman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Fri, 20 Oct 2023 01:20:57 +0000
Message-ID: <253879.c1771928607@nixpkgs.nixlore.dev>
In-Reply-To: <253879@nixpkgs.nixlore.dev>
References: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879#issuecomment-1771928607
X-GitHub-Login: thomashoneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah — nevermind, it's because env-paths shows up in the associated package.json file and there's a mismatch between that and the package-lock.json file. I thought the package-lock.json was the source of truth. False alarm.
