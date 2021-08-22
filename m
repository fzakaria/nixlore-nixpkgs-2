From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: optimize setAttrByPath and cleaup imports
Date: Sun, 22 Aug 2021 22:34:40 +0000
Message-ID: <134969.rc693566957@nixpkgs.nixlore.dev>
In-Reply-To: <134969.patch.3f4ce46a4702@nixpkgs.nixlore.dev>
References: <134969@nixpkgs.nixlore.dev> <134969.patch.3f4ce46a4702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134969#discussion_r693566957
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -56,9 +56,7 @@ rec {
>    */
>    setAttrByPath = attrPath: value:
>      if attrPath == [] then value

This conditional seems to have become redundant. I don't expect it to be particularly frequent, so it wouldn't surprise me if removing it improves performance. That might not show in the stats though. Not sure if this is relevant after the other suggestion, so try that one first.
