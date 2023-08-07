From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Mon, 07 Aug 2023 13:30:40 +0000
Message-ID: <240543.c1667864390@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1667864390
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey sorry to leave you without news for a while. I have an idea to make vcpkg much less brittle, and probably on par with the quality that would be expected with a nix package.
> 
> Instead of tricking vcpkg into thinking the root is in the home directory, I'm thinking of leaving the root to be in the nix store and telling vcpkg to do filesystem mutation elsewhere. This is possible as far as I know since vcpkg allows to change the location of everything except the license file and the lock file.
> 
> The problem is the lock file. An easy solution would be to simply make vcpkg not taking a lock (there's a cmd option for that!), but we could go a step further and implement our own locking with flock or something similar.

No worries. I think that's a good idea, but it wouldn't make the package less brittle in my opinion

Personally, I think it is brittle because it will most likely require the user to add an overlay.
If the user needs a vcpkg port that is unsupported, they need an overlay to replace it with a Nix package
If the user needs a vcpkg port that uses some obscure tool, they need an overlay to add it to the list of runtime dependencies

But as far as I know, there is no way to fix that without biting the bullet and writing a full fledged `vcpkg2nix`
