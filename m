From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Thu, 09 Feb 2023 00:07:22 +0000
Message-ID: <215170.c1423401119@nixpkgs.nixlore.dev>
In-Reply-To: <215170@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#issuecomment-1423401119
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how do I tell my desktop that Structorizer can only open XML files with `xmlns:nsd="https://structorizer.fisch.lu"`, or just `.nsd` files?

I think you have to create a new MIME type for that. The content of the file is explained [here](https://www.freedesktop.org/wiki/Specifications/AddingMIMETutor/). I think you can just create the file within installPhase as a heredoc and write it to `$out/share/mime/application/x-structorizer.xml` (or however you want to name the Mimetype).

I'm not sure whether there exist any nixpkgs-specific quirks, conventions or helper functions.
