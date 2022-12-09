From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 23:18:47 +0000
Message-ID: <205190.rc1044907217@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044907217
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +  # joins subpath components together
> +  joinSubpath = components:
> +    "./" +
> +    # An empty string is not a valid subpath, so we need to return a `.` when we have no components
> +    (if components == [] then "."
> +    else concatStringsSep "/" components);
> +
> +in /* No rec! Add dependencies on this file just above */ {

```suggestion
in /* No rec! Add dependencies on this file at the top. */ {
```
