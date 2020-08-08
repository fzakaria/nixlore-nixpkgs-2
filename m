From: "jcpetruzza" <jcpetruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakoune: rework plugin support
Date: Sat, 08 Aug 2020 14:51:37 +0000
Message-ID: <91792.c670937829@nixpkgs.nixlore.dev>
In-Reply-To: <91792@nixpkgs.nixlore.dev>
References: <91792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91792#issuecomment-670937829
X-GitHub-Login: jcpetruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, @eraserhd! 

I'm not sure what is the convention for naming packages in nixpkgs, tbh. My understanding was that the `-unwrapped` packages made sense when there were other versions of the same packages based on wrapping the binary with a shell script to select certain options. That way, the `-unwrapped` would serve as an entrypoint for that. Since with this change `kak` would no longer be based on a wrapper script, I though keeping the convention could be misleading. For what is worth, the convention of `package` and `package-with-plugins` is used elsewhere in nixpkgs too, e.g. with `gimp`.

The point about backwards compatibility is a very good one. If we were to go with `kakoune`/`kakoune-with-plugins`, we could perhaps make`kakoune-unwrapped` an alias to `kakoune` and mark it as deprecated.
