From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 10 Apr 2023 15:40:30 +0000
Message-ID: <197547.rc1161829921@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1158933702@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1158933702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1161829921
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -451,6 +476,7 @@ rec {
>            imports = m.imports or [];
>            options = m.options or {};
>            config = addFreeformType (addMeta (m.config or {}));
> +          class = m.class or null;

I've changed it to a non-shorthand-only attribute, just like `meta`. I don't think it needs to be internal, even if it's possibly rare for users to interact with it. Marking this with an underscore would lead to users taking the underscore less seriously.
