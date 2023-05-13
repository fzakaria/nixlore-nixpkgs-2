From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Sat, 13 May 2023 13:30:20 +0000
Message-ID: <229210.c1546653472@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-1546653472
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking out loud a bit. I think this should be a follow up PR, but I’d also like to see the 10.{12, 13, 14, 15} SDKs added to this, and the source-based SDK defined as an overlay over the upstream frameworks.

* There are different attributes between source-based and non-source SDKs. Harmonizing them would get rid of some of the friction when having to work with both SDKs (e.g., different sdk / MacOSX-SDK attributes).
* An overlay should facilitate an incremental approach to “ensourcifying” the SDK. The current approach seems to be all or nothing, which makes the barrier to bumping too high.
* Removal of `__propagatedImpureHostDeps`. The newer SDKs don’t seem to have any `__propagatedImpureHostDeps`, which I assume is because they use `.tbd` files instead of linking against the frameworks.

The last point is a pretty big assumption about whether we can put all the SDKs in this framework. Having them all work and build roughly the same way would go a long way towards making it easier to work with Darwin, bump the SDKs, and add more source-based components.
