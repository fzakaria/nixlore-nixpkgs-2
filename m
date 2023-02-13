From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Mon, 13 Feb 2023 10:45:22 +0000
Message-ID: <211855.rc1104286519@nixpkgs.nixlore.dev>
In-Reply-To: <211855.rc1101950572@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.rc1101950572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1104286519
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -412,10 +416,30 @@ rec {
> [...]
> +              then m
> +              else toString modulesPath + "/" + m
> +
> +            else if isConvertibleWithToString m
> +            then
> +              if m?key
> +              then
> +                throw "Module `${file}` contains a disabledModules item that is an attribute set that can be converted to a string (${toString m}) but also has a `.key` attribute (${m.key}) with a different value. This makes it ambigous which module should be disabled."

Done.
The other error messages are already ok
 - the one for non-string attrsets without key should keep recommending only the most explicit option: `.key`. It is also _technically correct_, even if it ignores the possibility of fixing the problem by making it `toString`-able. I'd like to keep the message simple and not explain what I consider irrelevant legacy behavior. If you disagree please leave a suggestion.
 - the final catch-all one already lists `value supported by toString`.
