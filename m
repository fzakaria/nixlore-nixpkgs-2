From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: assert that hash is not null
Date: Thu, 02 May 2024 14:54:07 +0000
Message-ID: <224284.rc1587789513@nixpkgs.nixlore.dev>
In-Reply-To: <224284.patch.5b6b01ac8466@nixpkgs.nixlore.dev>
References: <224284@nixpkgs.nixlore.dev> <224284.patch.5b6b01ac8466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224284#discussion_r1587789513
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -141,6 +141,8 @@ assert (lib.isList curlOpts) -> lib.warn ''
>      - If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
>        curlOptsList = [ ${lib.concatMapStringsSep " " lib.strings.escapeNixString curlOpts} ];'' true;
>  
> +lib.throwIfNot (hash_.outputHash != null) "the hash passed to fetchurl cannot be null"

```suggestion
lib.throwIf (hash_.outputHash == null) "the hash passed to fetchurl cannot be null"
```
