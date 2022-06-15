From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add `attrArgName`
Date: Wed, 15 Jun 2022 13:32:07 +0000
Message-ID: <177576.c1156478628@nixpkgs.nixlore.dev>
In-Reply-To: <177576@nixpkgs.nixlore.dev>
References: <177576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177576#issuecomment-1156478628
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem solved by this PR is not blocking other work anymore, at least not for me.

I've found another way of dealing with this. The #97378 discussion reminded me that it doesn't have to be `attrsOf moduleType`. By making it `attrsOf (submodule (f moduleType))`, I can avoid #177564.
