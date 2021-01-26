From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Align JDK packages
Date: Tue, 26 Jan 2021 04:52:20 +0000
Message-ID: <106716.c767294888@nixpkgs.nixlore.dev>
In-Reply-To: <106716@nixpkgs.nixlore.dev>
References: <106716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106716#issuecomment-767294888
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the chief advantages is that the zulu (Azul) binaries have passed [the JCK](https://openjdk.java.net/groups/conformance/JckAccess/) (aka the TCK), which the builds from source in nixpkgs have not.  My understanding (from brief slack conversations w/ AdoptOpenJDK contributors) is that those tests are, on occasion, sensitive to compiler flags etc.  (Though note that at the moment, AdoptOpenJDK [does not have access to the JCK](https://adoptopenjdk.net/quality.html).)

So it's possible in principle that the nix expressions for openjdk might have those things wrong and thus be producing JDK binaries that would not pass the JCK.

That said, I've been using nix builds of openjdk for several years in my development environment and never encountered a problem; I would feel safe recommending that my employer use nix openjdk builds in production, though for various reasons we don't do that now.
