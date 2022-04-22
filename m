From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Fri, 22 Apr 2022 03:25:05 +0000
Message-ID: <168175.c1105964861@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1105964861
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a coincidence I just encountered a need for lib.hasInfix and thought "hrm... i wonder if builtins.match can do better" and found this PR. Is there any reason not to merge?

Possible issues:
- inconsistent regex behavior: https://github.com/NixOS/nix/issues/1537
- evaluation with an old Nix. Looks like match has been around since [1.12](https://github.com/NixOS/nix/commit/976df480c918f050608f7a23a4a21415c43475c3), that should be fine

otherwise is seems to be used fairly infrequently. @DavHau: you do a lot of parsing, string manipulation, and usage of regex, thoughts?
