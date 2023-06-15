From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.hasPrefix`: init
Date: Thu, 15 Jun 2023 20:15:58 +0000
Message-ID: <237610.rc1231492576@nixpkgs.nixlore.dev>
In-Reply-To: <237610.patch.592213ad3f4d@nixpkgs.nixlore.dev>
References: <237610@nixpkgs.nixlore.dev> <237610.patch.592213ad3f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237610#discussion_r1231492576
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +173,51 @@ in /* No rec! Add dependencies on this file at the top. */ {
>            ${subpathInvalidReason subpath}'';
>      path + ("/" + subpath);
>  
> +  /*
> +  Whether the first path is a prefix of the second path.

Maybe also something like

```suggestion
  Whether the first path is a component-wise prefix of the second path.
```

To make it clear that `hasPrefix /foo/b /foo/bar == false`.
