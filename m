From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Thu, 04 Jun 2020 20:15:36 +0000
Message-ID: <89380.c639092518@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-639092518
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma 

> Deduplication of the NAR serialisation would be more reasonable, as it is the native format for Nix and might even be better dedupable.

I used tar as an approximation of NAR, just because I don't know how to make a `.nar` locally -- I don't expect there to be any difference in deduplication efficiency between .tar and .nar.

Why might NAR be better dedupable?

> zsync

Yes, the main difference between zsync and the git-style content-addressable deduplication tools is that with zsync, one needs to identify a "matching" local file to compare against. Bup and similar tools do not need that (they can fetch just the missing blocks). In turn `zsync` requires a simpler protocol (essentially HTTP Range requests with keepalive) instead of a `git clone`-like protocol.

So the zsync approach might require less server load (though I am not sure of that becuase you can do `git clone` also over normal HTTPS; I'm not sure how expensive that is in comparison).

> The other issue I have with the tools you mention: They are designed for deduplication during backup. This is much different from deduping the local nix store, where you want to have the store paths accessible. For distribution these tools would need a lot of coordination between client and server.

I don't quite understand this point. How does Why is "designed for deduplication during backup" different from deduping the local nix store?
