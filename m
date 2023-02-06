From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: couldn't find any versions but yarn install works
Date: Mon, 06 Feb 2023 14:23:43 +0000
Message-ID: <203708.c1419164188@nixpkgs.nixlore.dev>
In-Reply-To: <203708@nixpkgs.nixlore.dev>
References: <203708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203708#issuecomment-1419164188
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue for Marp. I think I found the root cause in my case. `mkYarnPackage` moves the original `package.json` to a path like `deps/yourproject/package.json` and creates a workspace `package.json`, but it does not copy the `resolutions` field from the original one. However, only the `resolutions` field in the root `package.json` is used. So it is indeed looking for packages in the local cache index which are not there.
