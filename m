From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Fri, 25 Mar 2022 13:23:36 +0000
Message-ID: <165756.c1079024192@nixpkgs.nixlore.dev>
In-Reply-To: <165756@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#issuecomment-1079024192
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the time to review this right now, but I think the nuget deps issue might come from the update script using `nix-shell`, which uses channels instead of your local nixpkgs checkout. Since the dotnet sdk got bumped a bit ago the one in your channel might still be outdated, which causes dotnet to fetch the old nuget packages. You could add `-I nixpkgs path/to/local/checkout` to the shebang, that might do the trick.

Kind of an annoying workaround, I plan to create a generic `dotnetUpdater` in the future which will take care of this.
