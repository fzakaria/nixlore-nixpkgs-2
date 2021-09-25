From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Sat, 25 Sep 2021 21:03:17 +0000
Message-ID: <138368.c927182531@nixpkgs.nixlore.dev>
In-Reply-To: <138368@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#issuecomment-927182531
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we just always do this, and add the baseruby to disallowedRequisites to enforce it?

baseruby isn't passed in the case of a native compile without `useRailsExpress`, so it still needs to at least be partially conditional. Do you mean we can just unconditionally sed out the `CONFIG["BASERUBY"]` lines because they presumably won't exist anyway? And likewise with the other coreutils entries?
