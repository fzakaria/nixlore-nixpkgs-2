From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt/KDE applications segfault on start due to stale qmlcache
Date: Fri, 23 Sep 2022 23:17:14 +0000
Message-ID: <177720.c1256789528@nixpkgs.nixlore.dev>
In-Reply-To: <177720@nixpkgs.nixlore.dev>
References: <177720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177720#issuecomment-1256789528
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's disappointing to hear this, but I believe it's not a NixOS-specific issue, as based on current adoption uptake, sooner or later every distribution/ISV/build-process will utilize reproducible build paradigms, [heavily relying on deterministic timestamps](https://reproducible-builds.org/docs/timestamps/). We might have to build a comprehensive set of arguments to convince the Qt community of this approach and why it is the right one.

While I agree with you wholeheartedly, it's not quite as clean for us in particular because the Nix store and package NAR format simply cannot represent an mtime that's not `1`. Other build systems could theoretically set SOURCE_DATE_EPOCH to a package build ID, or monotonic build sequence number, or the timestamp of the source, or a truncated hash of the source, and (probably) work. But Nix, uniquely I believe, cannot do this, and this is more what Thiago was criticizing earlier. I think, but have not confirmed, Qt does use SOURCE_DATE_EPOCH already for this purpose. It just has to change every build for the cache mechanism to work properly, which is a severe complication.

> If this happens on startup, the performance impact would be IMHO negligible, as the file has to be read into memory anyways and hashing is quite inexpensive (in terms of CPU consumption) nowadays, esp. since some CPUs now even have hashing instructions, e.g. [Intel® SHA Extensions](https://www.intel.com/content/www/us/en/developer/articles/technical/intel-sha-extensions.html).

I think on modern systems and use cases you are correct. More data would have to be read, as the .qml file must be read to hash it if its cache file exists. But since disks and hashing are so fast these days on desktop systems, and this caching was added relatively recently (5 or so years ago), it's not a serious concern in my mind for Nixpkgs.

It probably is a more serious concern for embedded-type Qt applications and the global Qt ecosystem. It's also possible AFAIK to load QML files over any URI so in theory this could result in network access too; it's fair to say upstream Qt has more to take into account than Nixpkgs.

> Instead of hashing at runtime, I'd be happy to see QML doing hashing at build-time as well as it avoids the runtime performance penalty completely, but this might be far more complex implementation wise as it would change the Qt build process to add the hash as some kind of metadata as a final step. I have right now no idea how to tackle this, although I like this approach from a theoretical perspective.

I'm not sure what a "build" might mean for a QML loaded over a network dynamically, but I somewhat doubt this actually happens in Nixpkgs. The process I was referring to here was the QRC mechanism, which must touch the QML files already. I hypothesize this is how essentially all QML files exist in Nixpkgs. EDIT: In fact actually, if this is true, and Qt does respect SOURCE_DATE_EPOCH, then we can use some source-seeded method to set it and that timestamp will be embedded into the executable and Nix not conceptualizing mtime is not a problem. I will have to check at some point...

> AFAIK this will generate a new user-specific cache directory for each build on the first application startup which won't be cleaned up in any way, so users will end up accumulating huge caches over time which they'll have to clean up manually.

Yes, this is true. Theoretically it is also the case if the user uninstalls some application as its cache files will never be deleted, but with Nix the user will have lots of versions so this a much greater problem. I wonder if it could be paired with a cleanup or expiry script, perhaps built into Qt itself. But this could lead to (somewhat improbable) race conditions.

Please also keep in mind I am not knowledgeable on the Qt ecosystem or internals to any significant degree.
