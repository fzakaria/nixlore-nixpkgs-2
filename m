From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Thu, 23 Mar 2023 12:35:29 +0000
Message-ID: <221716.c1481119890@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#issuecomment-1481119890
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it mainly that it only uses importCargoLock for git deps?

exactly.

> Also, is this PR also setting a new guideline that should be followed by packagers? If so, I think it should be mentioned in the manual.

The workflow should be the same. For a new or updated package, one would attempt to use the FOD builder by setting a cargoSha256. If the Cargo.lock of the package contains git dependencies, this will fail and refer to importCargoLock.

However I will write an explanation on this to make it easier to understand for people who are unfamiliar with the details.
