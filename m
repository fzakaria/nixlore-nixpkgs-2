From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/debug: add traceFnSeqN
Date: Sun, 24 Jan 2021 15:46:39 +0000
Message-ID: <110672.rc563310905@nixpkgs.nixlore.dev>
In-Reply-To: <110672.patch.41e13149f72b@nixpkgs.nixlore.dev>
References: <110672@nixpkgs.nixlore.dev> <110672.patch.41e13149f72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110672#discussion_r563310905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/debug.nix b/lib/debug.nix
> @@ -148,6 +148,23 @@ rec {
> [...]
> +       trace: { fn = "id"; from = { a.b = {…}; }; to = { a.b = {…}; }; }
> +       => { a.b.c = 3; }
> +  */
> +  traceFnSeqN = depth: name: f: v: lib.traceSeqN (depth + 1) {
> +    fn = name;
> +    from = v;
> +    to = f v;
> +  } (f v);

This calls the function twice, you need a `let result = f v; in ` to prevent that
