From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Mon, 23 Jan 2023 19:54:00 +0000
Message-ID: <181787.c1400894570@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1400894570
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kylesferrazza is there a particular reason you updated watchman to `fmt_9`? [It looks like watchman still depends on fmt 8](https://github.com/facebook/watchman/blob/72203852145d6b41ef777fa32aa3ec986e89a944/build/fbcode_builder/manifests/fmt) and I think this is the cause of the remaining build failures.

I spot checked one other dep, `edencommon`, [and it too seems to depend on fmt 8, not 9](https://github.com/facebookexperimental/edencommon/blob/19eed5961d6a255430f2e10003eb64793f8ffec8/build/fbcode_builder/manifests/fmt).

[Same for folly](https://github.com/facebook/folly/blob/main/build/fbcode_builder/manifests/fmt)
