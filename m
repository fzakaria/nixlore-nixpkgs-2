From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Wed, 12 Jul 2023 17:19:28 +0000
Message-ID: <237439.rc1261485298@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1261253379@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1261253379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1261485298
X-GitHub-Login: infinisil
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

This tool works only using static analysis on Nix files, but such paths require evaluation to know, so we cannot fully handle them even with minver 2.4+. Originally I thought such paths couldn't be handled at all, but now I'm realizing that we can just use the statically known path elements, ignoring the rest. I'll adjust the code and add comments to explain this.
