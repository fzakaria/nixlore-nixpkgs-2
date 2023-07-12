From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 14:58:05 +0000
Message-ID: <237439.rc1261313661@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1261253379@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1261253379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1261313661
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/reference/src/main.rs b/pkgs/test/named-hierarchy/reference/src/main.rs
> @@ -0,0 +1,139 @@
> [...]
> +
> +        if node.kind() != NODE_PATH {
> +            continue
> +        }
> +        let text = node.text().to_string();
> +        let line = line_index.line(node.text_range().start().into());
> +
> +        // Filters out ./foo/${bar}/baz

path interpolation isn't available in nix 2.3, a comment should be added that mentions that it can be removed after minver is 2.4+
