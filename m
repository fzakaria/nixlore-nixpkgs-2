From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't detect UID/GID collisions
Date: Thu, 11 Feb 2021 14:42:13 +0000
Message-ID: <112647.c777510069@nixpkgs.nixlore.dev>
In-Reply-To: <112647@nixpkgs.nixlore.dev>
References: <112647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112647#issuecomment-777510069
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 11-02-2021 06:22:46, Guillaume Girol wrote:
> Failing on generation activation does not look like a good idea because then
> affecting a new user imperatively can make *previous* generation unbootable.

yep, that sounds like a real issue.

I guess the best way would be to disallow services without UID configuration.
This way, the admin _must_ provide a UID for each service they configure.

At this point, this sounds like the only approach that might work.
