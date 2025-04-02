From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move objectstore options into settings
Date: Wed, 02 Apr 2025 07:57:45 +0000
Message-ID: <245352.rc2024282405@nixpkgs.nixlore.dev>
In-Reply-To: <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
References: <245352@nixpkgs.nixlore.dev> <245352.patch.d4c1fd9c8fa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245352#discussion_r2024282405
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -276,6 +276,20 @@
> [...]
> +    "objectstore": {
> +      "arguments": {
> +        "secret": "mysecret123",
> +        "sse_c_key": "mysecret123"
> +      }
> +    }
> +  }
> +  Additionally set settings.objectstore.class = "\\OC\\Files\\ObjectStore\\S3" in S3 should be used.

I think this paragraph deserves a bit more love and seems kinda hard to follow.

A few suggestions:

* Making it explicit what needs to change. I.e.

> The config
> ```nix
> {
>   # old config here
> }
> ```
> becomes
> ```nix
> # new config here
> ```

where stuff like renames `useSsl`/`usePathStyle` and the new `objectstore.class` are also added. Two short bullet points about these aspects may also help.

Also, when referencing options, please use backticks and use the full option name, I don't expect people to otherwise know what we're talking about.

Finally, keep in mind that a single newline in markdown doesn't cause a newline in the final text, two are needed for a new paragraph. I think this is what we'd need after the first sentence.
