From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Fri, 18 Aug 2023 08:57:42 +0000
Message-ID: <249836.c1683591192@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1683591192
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, the usual bad reading comprehension and I didn't look at the paths that were listed closely enough.
I would suggest, if possible, using something like ``/dev/disk/by-uuid/XXXX`` instead until this is fixed.

As for the fix, while it would break the use-case of colon-separated ``/dev/disk/by-path`` entries, we could add a conditional to skip specifying the ``IFS`` if it is the aforementioned path.
