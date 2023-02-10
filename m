From: "andrewsmith" <andrewsmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk: init at 0.20.0
Date: Fri, 10 Feb 2023 19:46:25 +0000
Message-ID: <214481.c1426260526@nixpkgs.nixlore.dev>
In-Reply-To: <214481@nixpkgs.nixlore.dev>
References: <214481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214481#issuecomment-1426260526
X-GitHub-Login: andrewsmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wait, actually I do have one suggestion. Instead of creating an entirely new derivation for the newer `libpg_query`, I'd suggest either:
> 
> * trying to upgrade `libpg_query` if possible (preferred) and fixing downstream issues
> * creating a `generic.nix` builder with shared logic for building `libpg_query` and then reference that to build all available versions
>   if you search `nixpkgs` for `generic.nix` you'll see several examples of how to do this

@Gabriella439, thanks for the feedback! With this, I'm introducing an older version (13-2.2.0) versus the current in nixpkgs (15-4.1.0), since Squawk doesn't handle the newer parse AST properly yet. I'm sure that can get resolved in the project eventually, but I wanted to get this working as-is first.

I am happy to pull out the generic builder code. One thing that I wanted to ensure was that automated tools like [nixpkgs-update](https://github.com/ryantm/nixpkgs-update), which I see has been suggesting updates for this. Do you know offhand whether that works with the generic.nix style? If not, I can look into it.
