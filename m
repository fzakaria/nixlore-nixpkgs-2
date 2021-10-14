From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run JetBrains products.
Date: Thu, 14 Oct 2021 20:53:53 +0000
Message-ID: <141625.c943723789@nixpkgs.nixlore.dev>
In-Reply-To: <141625@nixpkgs.nixlore.dev>
References: <141625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141625#issuecomment-943723789
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue. Setting `GDK_` environment variables causes the issue. I had `GDK_SCALE=0.5` to make text more readable on my monitor. Resetting it to one made the program launch.

It's an issue with JetBrains I think: https://youtrack.jetbrains.com/issue/IDEA-250371

Is there a way to push JVM parameters using the derivation? That would allow for the temporary fix as described here: https://youtrack.jetbrains.com/issue/IDEA-250371#focus=Comments-27-4839653.0-0
