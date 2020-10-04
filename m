From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{irctokens,ircstates,ircrobots}: init
Date: Sun, 04 Oct 2020 16:31:51 +0000
Message-ID: <99521.rc499264300@nixpkgs.nixlore.dev>
In-Reply-To: <99521.patch.f31f1020bc9b@nixpkgs.nixlore.dev>
References: <99521@nixpkgs.nixlore.dev> <99521.patch.f31f1020bc9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99521#discussion_r499264300
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ircrobots/default.nix b/pkgs/development/python-modules/ircrobots/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    anyio
> +    asyncio-throttle
> +    ircstates
> +    async_stagger
> +    async-timeout
> +  ] ++ lib.optional (pythonOlder "3.7") [

```suggestion
  ] ++ lib.optionals (pythonOlder "3.7") [
```
