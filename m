From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/make-options-doc: render with markdown-it-py
Date: Thu, 19 Jan 2023 21:55:22 +0000
Message-ID: <211598.rc1081911268@nixpkgs.nixlore.dev>
In-Reply-To: <211598.rc1081897098@nixpkgs.nixlore.dev>
References: <211598@nixpkgs.nixlore.dev> <211598.rc1081897098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211598#discussion_r1081911268
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -104,7 +104,7 @@ def admonition(self, text, kind):
>          if kind not in admonitions:
>              raise NotImplementedError(f"admonition {kind} not supported yet")
>          tag = admonitions[kind]
> -        return f"<{tag}><para>{text.rstrip()}</para></{tag}>"
> +        return f"<para><{tag}>{text.rstrip()}</{tag}></para>"

mostly to keep diffs small for those who want to inspect the xml diffs to verify conversions, but to an extent also to shut up the schema checks. we've run into so many problems where schema checks failed with just plain incorrect error messages, and sometimes adding extra paras helped. (the cause may have since been fixed, but we'd rather not touch this part again except to remove docbook entirely)
