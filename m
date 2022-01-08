From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: build fat library for x86_64, arm64, arm64e on darwin
Date: Sat, 08 Jan 2022 07:57:48 +0000
Message-ID: <153441.c1007904774@nixpkgs.nixlore.dev>
In-Reply-To: <153441@nixpkgs.nixlore.dev>
References: <153441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153441#issuecomment-1007904774
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 so depending on the macOS version you end up on, and we don't really have control over the macOS version the end user ends up using, `dyld` will expect arm64, arm64e or x86_64 (though we could argue for x86_64, that this is unlikely with the guard; however better safe than sorry).

So we'd better build a fat library with all slices, to insulate us from the underlying system changing requirements in dyld.

This did build flawlessly on an old BigSur revision, that nixOS builders run. It failed on more recent BigSur builder and Monterey builders that my hydra runs, as they expect different architectures (most likely arm64e; however I also believe that BigSurs dyld has a bug in which non-far dylibs are erroneously rejected).
