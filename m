From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: 7.3.3 -> 7.4
Date: Tue, 15 Feb 2022 19:50:30 +0000
Message-ID: <159226.rc807260033@nixpkgs.nixlore.dev>
In-Reply-To: <159226.rc806713340@nixpkgs.nixlore.dev>
References: <159226@nixpkgs.nixlore.dev> <159226.rc806713340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159226#discussion_r807260033
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/key/default.nix b/pkgs/applications/science/logic/key/default.nix
> @@ -38,7 +38,8 @@ let
>          | sh
>      '';
>      outputHashMode = "recursive";
> -    outputHash = "sha256-1TWySkS8w7L6Q+V946kcLOnM4hL3fieFvLrF5BZAlh4=";
> +    outputHashAlgo = "sha256";
> +    outputHash = "sha256-GjBUwJxeyJA6vGrPQVtNpcHb4CJlNlY4kHt1PT21xjo=";

Yes, it is. But when I update Gradle, and I need to update KeY, then I go to that file and manually do

```patch
-    outputHash = "sha256-...";
+    outputHash = "";
```

Now, without `outputHashAlgo = "sha256";`, this will fail to evaluate (because it's unclear which hash to use). So in order to allow just setting `outputHash = "";` quickly (and not make any other modifications), I decided to add `outputHashAlgo = "sha256";`.

This is in attempt to minimize the number of steps I have to do to keep dependents building whenever I update Gradle. Updating all dependencies manually is quite cumbersome in itself. Is there a quicker way to do this?

I'll revert that if reviewers insist.
