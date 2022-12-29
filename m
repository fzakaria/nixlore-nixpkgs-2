From: "shawnfunke" <shawnfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Thu, 29 Dec 2022 09:28:21 +0000
Message-ID: <193682.c1367185594@nixpkgs.nixlore.dev>
In-Reply-To: <193682@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#issuecomment-1367185594
X-GitHub-Login: shawnfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Updated to **2022-12-23**.
> 2. Dropped a patch that prevented running git during build process. Thanks to artempyanykh/marksman#125.
>
> Now the version string reported by `marksman --version` is `1.0.0-2022-12-23` (upstream binaries have version like `1.0.0-662682b`). `1.0.0` is still hard-coded here: https://github.com/artempyanykh/marksman/blob/662682b9d5fc163ed4be3ce0dba54febd6258bf3/Marksman/Marksman.fsproj#L7
>
> @SuperSandro2000, what do you think if we change a version of the package to `1.0.0-<git tag>` too? I don't think that `1.0.0` has any meaning upstream, it's like a placeholder for version (at least for now).

I suggest to use the version as the suffix instead, for example `1.0.0-2022-12-28`, this will make reporting issues upstream easier. Using the tag would also match the Homebrew Formula behaviour. See homebrew/homebrew-core#118817

If you'd like to use a SHA or similar as the suffix, note that the suffix can not start with a `0`, for example `1.0.0-0ab532` would result in a build failure due to a invalid version format. So you need add a prefix character.
