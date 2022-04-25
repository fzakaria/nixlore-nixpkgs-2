From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix failing build on Darwin
Date: Mon, 25 Apr 2022 18:02:33 +0000
Message-ID: <170291.c1108874395@nixpkgs.nixlore.dev>
In-Reply-To: <170291@nixpkgs.nixlore.dev>
References: <170291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170291#issuecomment-1108874395
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please cherry-pick against `staging-next` branch instead (and force-push).

Done.

> I believe the convention we use is to add `CoreServices` to the function arguments, and then add it to the callPackage argument set in top-level with `inherit`. If you search through top-level you'll see a better example -- apologies for the terrible explanation.

No worries. I know what you mean. I originally avoided it here since I assumed git was doing it for a reason with `darwin.Security`. I went ahead and changed it to pass `Security` and `CoreServices` via `callPackage`.
