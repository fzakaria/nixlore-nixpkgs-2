From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 04 Mar 2024 16:14:01 +0000
Message-ID: <190129.c1976944764@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1976944764
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We probably also need to decide how far we'll source build (e.g. if 8.0.106 is out, will we do 8.0.101 -> 8.0.102 -> ... -> 8.0.106 or will we build 8.0.106 directly bootstrapping from MSFT distributed one?)

> Hopefully you can re-use your 8.0.105 builds? It's often possible to skip some intermediate builds. I recently used 7.0.113 to build 7.0.115, but could not use 7.0.113 to build 7.0.116 directly.

My plan in the short-term was to bootstrap using the corresponding binary build, or possibly another recent one.

Maintaining a long chain of SDKs in nixpkgs is probably not reasonable.  Some other options that come to mind:

- maintain binary blobs outside of nixpkgs

This is done to bootstrap other stdenv stuff, where the sdk requirements to build dotnet are so strict, it seems like it would be a mess.

- bootstrap with pinned older versions of nixpkgs

Does anything else do this?  It would be somewhat elegant, but the results in the binary cache could be extremely difficult to rebuild.

- borrow packages from other distros

This could probably be done as a backup, and might at least provide binaries with a more favourable licence?


> Maybe we might need to individually check out the SDK repo and then build that using the source-build SDK from 8.0.1xx?

I actually had a quick look at this.  It might actually work, but you start out with a huge list of nuget dependencies (e.g. roslyn), and would have to recursively write derivations for all of them in order to remove binary dependencies.  Nix would actually be very good for this task, but it's probably a huge job, and it's essentially doing exactly what the VMR does.

It seems to me that the big problem is the lack of a consistent process for building dotnet packages from source, and the VMR only exists to work around that.
