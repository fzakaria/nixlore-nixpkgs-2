From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Wed, 31 May 2023 17:28:38 +0000
Message-ID: <222981.rc1212061200@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1210207680@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1210207680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1212061200
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset.nix b/lib/fileset.nix
> @@ -0,0 +1,856 @@
> [...]
> +  /*
> +  Import a file set into the store.
> +  This function takes an attribute set as an argument with these attributes:
> +
> +  - `fileset`: The set of files to import into the store.
> +    Use the `lib.fileset` combinator functions to define this value.
> +
> +  - `entryPoint`: The local directory that the resulting directory should focus on, meaning that if you `cd` into the resulting directory, all files in the fileset are accessible at paths relative to the `entryPoint`.

Yeah this is hard to explain properly. I should reword this slightly, but the second part of this sentence is not too bad imo:

> meaning that if you `cd` into the resulting directory, all files in the fileset are accessible at paths relative to the `entryPoint`.

An example:

With a file set like this:
```
/home/user/my/project
- frontend
  - index.html
- common
  - vars.h
```

And `entryPoint` being `/home/user/my/project/frontend`, this works:
```
cd ${addToStore { ... }}
cat ./index.html ../common/vars.h
```

Underneath, a store path like this is created:
```
/nix/store/...
- frontend
  - index.html
- common
  - vars.h
```

However instead of pointing at it directly, the resulting string (via `outPath`) points at `/nix/store/.../frontend` instead, in order for the `cd` and `cat` to work correctly.
