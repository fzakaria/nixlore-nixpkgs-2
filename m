From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM native images unnecessarily reference the GraalVM store path
Date: Tue, 05 Oct 2021 01:59:37 +0000
Message-ID: <140544.c933995717@nixpkgs.nixlore.dev>
In-Reply-To: <140544@nixpkgs.nixlore.dev>
References: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-933995717
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Did you take a look at PR https://github.com/NixOS/nixpkgs/pull/140287?

That PR introduces the `lib` output that includes the dynamic libraries used at runtime. So if you link using `${graalvm11-ce.lib}/lib` instead of `${graalvm11-ce.out}/lib`, this will reduce the closure size a lot.

You can see at the commits how much the closure sizes for GraalVM are currently. They're much smaller (`babashka` was 2GB before, now it is ~120MB).
