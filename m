From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mednaffe unable to find mednafen
Date: Thu, 21 Jan 2021 22:07:36 +0000
Message-ID: <110072.c764972195@nixpkgs.nixlore.dev>
In-Reply-To: <110072@nixpkgs.nixlore.dev>
References: <110072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110072#issuecomment-764972195
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered a similar problem when [packaging sdlpop](#109146). My solution there was to write a short wrapper script which adjusts a certain symlink, ensuring that it always points to the correct store path. This workaround is not really in the spirit of Nix, but I considered this to be the best simple solution.

With mednaffe, a wrapper could parse .config/mednaffe.conf and at least warn if the path there is out of date, but ideally fail (in case the old binary is still around, we wouldn't want to accidentally use it (for instance if it had known vulnerabilities)).
