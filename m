From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 04 Sep 2023 14:23:36 +0000
Message-ID: <246115.c1705357148@nixpkgs.nixlore.dev>
In-Reply-To: <246115@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#issuecomment-1705357148
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be possible to move (at least) `formats.libconfig.type` outside `pkgs`? Otherwise modules depending on this type must use `meta.buildDocsInSandbox = false`.

This is a broader issue that applies to all formats. I'd like to have a module argument called `formats` that is `pkgs.formats` but partly stubbed out when building docs. I don't think it has to be completely separate, and separating it would remove the benefit of configuring both the type and the generator simultaneously (where that's relevant - not JSON for instance, but iirc for INI it matters). It's nice for them to be guaranteed to be in sync.
