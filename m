From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Wed, 05 Apr 2023 19:33:42 +0000
Message-ID: <197547.rc1158933702@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1158933702
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -451,6 +476,7 @@ rec {
>            imports = m.imports or [];
>            options = m.options or {};
>            config = addFreeformType (addMeta (m.config or {}));
> +          class = m.class or null;

```suggestion
          class = m._class or null;
```

This feels like something that end users shouldn't set, so maybe it should be indicated as internal.
