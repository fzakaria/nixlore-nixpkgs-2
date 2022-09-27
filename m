From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 27 Sep 2022 14:53:28 +0000
Message-ID: <177272.rc981354024@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r981354024
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -360,11 +464,24 @@ let
> [...]
> +    in if warnings != [] then
> +      let
> +        hasUnignoredWarning = !(lib.all (ignoreWarning attrs) warnings);
> +      in {
> +        valid = if hasUnignoredWarning then "no" else "warn";
> +        reason = "warning";
> +        errormsg = if hasUnignoredWarning then "has some warnings that must be acknowledged" else "has the following ignored warnings: [${lib.pipe warnings [
> +          (lib.filter (ignoreWarning attrs))

```suggestion
```
This should be a no-op, right?
