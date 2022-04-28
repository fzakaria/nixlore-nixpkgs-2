From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Thu, 28 Apr 2022 09:17:03 +0000
Message-ID: <157178.c1111959803@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1111959803
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing! The reason I disabled `ENABLE_STRICT` is because it enables `-Werror` which IMO should never be used as part of a normal build, only as part of a CI/lint pass on the upstream project. Having it enabled essentially guarantees that a project only builds using a specific version of a specific compiler as any future versions or different compilers will probably have better/more warnings, failing the build. Since this is a downstream build the maintainers here aren't in a position to fix the warnings anyways.

I saw the dependency cleanup commit, but I somehow missed integrating it. I'll fix it.

Not sure if we should bother with release notes as this is essentially just a big update. But I'll let the reviewers be the judge of that.
