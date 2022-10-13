From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Thu, 13 Oct 2022 20:42:36 +0000
Message-ID: <146406.c1278158052@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-1278158052
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin it's even crazier. nscd can't really "not cache" (see https://github.com/NixOS/nixpkgs/issues/135888#issuecomment-1278129060), and client code uses `GETFDHST` to get an FD to peek in the cache structures.

If there recently was a forward lookup, chances are this finds the reverse lookup. And that's why GETAI isn't called in these cases.
