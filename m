From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Wed, 05 Apr 2023 19:27:17 +0000
Message-ID: <197547.rc1158928603@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1158928603
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -461,9 +487,13 @@ rec {
>          imports = m.require or [] ++ m.imports or [];
>          options = {};
>          config = addFreeformType (removeAttrs m ["_file" "key" "disabledModules" "require" "imports" "freeformType"]);

```suggestion
        config = addFreeformType (removeAttrs m ["_file" "key" "disabledModules" "require" "imports" "freeformType" "class"]);
```

Otherwise you can't do `imports = [ { class = "nixos" } ]`
