From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 09:27:50 +0000
Message-ID: <113661.rc649832172@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.14e3a39c6667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649832172
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/switchs.nix b/lib/switchs.nix
> @@ -0,0 +1,75 @@
> [...]
> +           { cond = n == 1; out = "one";  }
> +         ] "I do not count beyond one"; in
> +       [ (alphanum 0) (alphanum 1) (alphanum 42) ]
> +       ```
> +      => `[ "zero" "one" "I do not count beyond one" ]`
> +
> +  */
> +  switch-if = c: d: (findFirst (getAttr "cond") {} c).out or d;

Please use camelCase (`switchIf`).
