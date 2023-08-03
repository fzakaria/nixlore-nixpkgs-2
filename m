From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: add `meta.mainProgram`
Date: Thu, 03 Aug 2023 09:58:42 +0000
Message-ID: <246943.c1663690450@nixpkgs.nixlore.dev>
In-Reply-To: <246943@nixpkgs.nixlore.dev>
References: <246943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246943#issuecomment-1663690450
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several compelling reasons to avoid using a `with` statement.

Firstly, employing such a statement imports all the functions from `lib` into your current scope. This can potentially cloud your code's clarity and lead to confusion. A more preferable alternative would be using a targeted statement like `inherit (lib) abc def;` which enhances the readability of your code. This way, you can accurately trace the origin of each function.

Secondly, a `with` statement could interfere with your Language Server Protocol (LSP). Given that the entire `lib` scope is imported, your LSP might struggle to pinpoint the sources of various functions, resulting in a poor development experience.

There are additional considerations regarding this topic that fall outside my expertise, but I encourage you to post this question on discourse for a more comprehensive discussion.

You can find a very good article about that on [nix.dev](https://nix.dev/recipes/best-practices#with-scopes).

There is also this RFC: https://github.com/r-burns/nixos-rfcs/blob/rfc-inherit-as-list/rfcs/0110-inherit-as-list.md
